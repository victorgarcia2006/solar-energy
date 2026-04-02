import { Injectable } from '@nestjs/common';
import { CreateSolarDataDto } from './dto/create-solar-data.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { SolarData } from '../schemas/solar-data.schema';

@Injectable()
export class SolarDataService {
  constructor(@InjectModel('SolarData') private solarModel: Model<SolarData>) {}

  create(createSolarDataDto: CreateSolarDataDto) {
    const createdSolarData = new this.solarModel(createSolarDataDto);
    return createdSolarData.save();
  }

  findAll() {
    return this.solarModel.find().sort({timestamp: -1}).exec();
  }

  findTheLast(){
    return this.solarModel.findOne().sort({timestamp: -1}).exec();
  }
}
