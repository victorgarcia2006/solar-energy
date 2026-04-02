import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHello(): string {
    return 'Hola desde la API de este proyecto que me está matando :D!';
  }
}
