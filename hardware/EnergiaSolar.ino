#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>
#include <math.h>
#include <LiquidCrystal_I2C.h>
#include <RtcDS1302.h>
#include <SPI.h>
#include <Wire.h>

const char* ssid = "S24 FE de García Calvillo";   // Cambia por tu red
const char* password = "08Mayo_2006";
const char* serverUrl = "https://solarenergyapi.onrender.com/solar-data";  // API NestJS 

#define CLK_PIN  18
#define DAT_PIN  19
#define RST_PIN  23

LiquidCrystal_I2C lcd(0x27, 16, 2);  // Dirección I²C del LCD
ThreeWire myWire(DAT_PIN, CLK_PIN, RST_PIN);
RtcDS1302<ThreeWire> rtc(myWire);

const int ldrPin = 34;
const int numReadings = 5;             // Número de mediciones para la integración
float irradiance[numReadings];           // Almacena mediciones de luz
unsigned long timestamps[numReadings];  // Tiempo de cada medición
int measureIndex = 0;
float energy = 0.0;
RtcDateTime now;

//Super indice o elevado al cuadrado
byte super2[8] = {
  0b00110,
  0b01001,
  0b00010,
  0b00100,
  0b01111,
  0b00000,
  0b00000,
  0b00000
};

void setup() {
  Serial.begin(115200);  //Empieza la comunicacion serial
  WiFi.begin(ssid, password); //Empieza la comunicación por WIFI
  Wire.begin(21, 22); // SDA en GPIO21, SCL en GPIO22
  lcd.init();
  lcd.backlight(); //Inicializa la pantalla LCD */
  lcd.createChar(0, super2);
  rtc.Begin();
  if (!rtc.IsDateTimeValid()) {
    Serial.println("⚠️ Fecha y hora no válidas, configurando...");
    rtc.SetDateTime(RtcDateTime(__DATE__, __TIME__)); // Establece la fecha y hora del compilador
  }
}

void loop() {
  if (measureIndex < numReadings) {
    //Obtener tiempo actual
    now = rtc.GetDateTime();

    // Calcular el tiempo en segundos transcurridos en el día
    uint32_t segundos_totales = (now.Hour() * 3600) + (now.Minute() * 60) + now.Second();

    //Obtenemos primero el valor de la irradiancia
    float ldrValue = (analogRead(ldrPin) * 3.3) / 4095; //Lectura de LDR
    double lux = getIntensity(ldrValue); //Conversion a LUX
    double irr = lux / 120; //Conversion a W/m^2

    irradiance[measureIndex] = irr; //Guardo la lectura de luz en el array
    timestamps[measureIndex] = segundos_totales; //Guarda los segundos 

    limpiarFila(0);
    lcd.setCursor(0,0);
    lcd.print("Luz: ");
    lcd.print(irradiance[measureIndex]);
    lcd.print(" W/m");
    lcd.write(byte(0));

    enviarDatos(irradiance[measureIndex], energy, now);

    measureIndex++;
    delay(5000);
  } else {
    energy = 0.0;
    // Calcular integración numérica con el método del trapecio
    for (int i = 0; i < numReadings - 1; i++) {
      float dt = (timestamps[i + 1] - timestamps[i]); // Tiempo en segundos
      energy += 0.5 * dt * (irradiance[i] + irradiance[i + 1]); // Método del trapecio
    }

    limpiarFila(1);
    lcd.setCursor(0,1);
    lcd.print("E: ");
    lcd.print(energy);
    lcd.print(" J/m");
    lcd.write(byte(0));

    enviarDatos(irradiance[4], energy, now);

    measureIndex = 0; // Reiniciar para nueva medición
  }
}

double getIntensity(float voltOut) {
  int A = 140634.91;         //Constante A para LDR
  float B = 0.5675;       //Constante B para LDR
  int resF = 10000;    //La resistencia del divisor del voltaje
  float voltIn = 3.3;  //El voltaje que proveerá el ESP32

  if (voltOut <= 0) {
    return 0;  // Evita división por 0
  }

  float resLDR = resF * ((voltIn / voltOut) - 1);  //Despeje de la formula de división de voltaje

  if (resLDR <= 0) {
    return 0;  // Evita errores con potencias de bases negativas
  }

  double lux = pow((resLDR / A), (1.0 / (-B)));

  return lux;
}

// Función para limpiar una fila específica
void limpiarFila(int fila) {
  lcd.setCursor(0, fila);  // Mover cursor al inicio de la fila
  for (int i = 0; i < 16; i++) {  // Asumiendo LCD de 16 caracteres por fila
    lcd.print(" ");  // Imprimir espacios en blanco
  }
  lcd.setCursor(0, fila);  // Regresar el cursor al inicio de la fila
}

void enviarDatos(double luz, float energia, RtcDateTime now) {
  if (WiFi.status() == WL_CONNECTED) {
    HTTPClient http;
    http.begin(serverUrl);
    http.addHeader("Content-Type", "application/json");

    StaticJsonDocument<200> jsonDoc;
    jsonDoc["luz"] = luz;
    jsonDoc["energia"] = energia;

    char timestamp[20];
    snprintf(timestamp, sizeof(timestamp), "%04u-%02u-%02u %02u:%02u:%02u",
           now.Year(), now.Month(), now.Day(),
           now.Hour(), now.Minute(), now.Second());

    jsonDoc["timestamp"] = timestamp;

    String jsonData;
    serializeJson(jsonDoc, jsonData);

    Serial.println(jsonData);
    
    int httpResponseCode = http.POST(jsonData);
    Serial.println(httpResponseCode);
    http.end();
  }
}
