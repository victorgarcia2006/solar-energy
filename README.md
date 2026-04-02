# Estimación de Energía Solar con Integración Numérica

### Materiales

- **ESP32** (para conectividad WiFi y envío de datos)
- **LDR + resistencia de 10kΩ** (para medir la luz solar)
- **Pantalla LCD 16x2 con I²C** (para mostrar valores en tiempo real
- **Módulo de tiempo real DS1302** (para medir el tiempo de cada intervalo)

### Conceptos matemáticos

Para calcular la energía solar recibida en una superficie, se tiene que utilizar la siguiente integral:

$$
E = \int_{t_1}^{t_2} I(t)dt = \frac{J}{m^2}
$$

Donde:

$E$ = Energía solar recibida en una superficie 

$I(t)$= Es la irradiancia que cambia con respecto al tiempo ( $W/m^2$)

$t$ = El tiempo transcurrido ( $s$ )

$t_n$= Los limites superiores e inferiores ( $s$ )

Como se puede observar, esta integral dará una magnitud medida en Joules sobre metro cuadrado. Ahora, las mediciones que hará el circuito no será con una función que se pueda expresar algebraicamente, por lo cual se necesitará un método numérico para poder aproximar el área bajo la curva, y así determinar la integral. 

Para este proyecto se eligió método del trapecio, el cual, su formula es la siguiente:

$$
E \approx \frac{1}{2} \sum_{i=1}^{n-1}(I_i + I_{i+1})(t_{i+1}-t_i)
$$

Por último, se tiene que tener en cuenta que el LDR que se usará para el circuito, no mide irradiancia, si no la iluminancia (lux), la cual representa la cantidad de luz incidente en un área, mientras que la irradiancia mide la potencia de la radiación electromagnética. Por lo cual, se necesita una conversión. Aunque primero, hay que tener en cuenta, cómo mide la iluminancia. 

Primero, la iluminancia por medio del LDR se obtiene de la siguiente manera:

$$
R_{LDR}=A⋅(Lux)^{−B}
$$

Donde A y B son constantes que dependen del modelo del LDR, que por medio de un proceso de calibración, sabiendo qué valor de resistencia tiene en ciertas circunstancias, se puede deducir. El problema es que nuestra $R_{LDR}$ no la podemos obtener solo por medio de esta ecuación, ya que el LDR está en un divisor de voltaje, entonces por medio de la ecuación del divisor de voltaje se puede obtener:

$$
V_{out} = V_{in} \times \frac{R_f}{R_{LDR} + R_f}
$$

Despejando $R_{LDR}$

$$
R_{LDR} = R_f \times \left ( \frac{V_{in}}{V_{out}}-1 \right )
$$

Entonces, como ya sabemos $R_{LDR}$

$$
Lux = \left( \frac{R_{LDR}}{A} \right)^{\frac{1}{-B}}
$$

Ahora, se está obteniendo luminancia, pero se necesita irradiancia, entonces a continuación se muestra como se puede determinar.

La relación entre lux y la irradancia ( $W/m^2)$ depende de la longitud de onda de la luz, pero una aproximación común para la luz solar es;

$$
1 \ W/m^2 \approx 120\ lux
$$

Haciendo el despeje tendríamos lo siguiente:

$$
I = \frac{lux}{120}
$$

 Con esto, ya se puede hacer la aproximación de la energía solar