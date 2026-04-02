import { Module } from '@nestjs/common';
import { SolarDataService } from './solar-data.service';
import { SolarDataController } from './solar-data.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { SolarDataSchema } from '../schemas/solar-data.schema';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: 'SolarData', schema: SolarDataSchema }
    ])
  ],
  controllers: [SolarDataController],
  providers: [SolarDataService],
})
export class SolarDataModule {}
