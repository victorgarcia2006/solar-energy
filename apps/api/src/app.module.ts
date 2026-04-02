import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { SolarDataModule } from './solar-data/solar-data.module';
import { MongooseModule } from '@nestjs/mongoose';
import * as dotenv from 'dotenv';

dotenv.config({ path: process.cwd() + '/.env' });

@Module({
  imports: [MongooseModule.forRoot(process.env.DATABASE_URL), SolarDataModule],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
