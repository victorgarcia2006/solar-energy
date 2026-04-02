import { Controller, Get, Post, Body } from '@nestjs/common';
import { SolarDataService } from './solar-data.service';
import { CreateSolarDataDto } from './dto/create-solar-data.dto';
@Controller('solar-data')
export class SolarDataController {
  constructor(private readonly solarDataService: SolarDataService) {}

  @Post()
  create(@Body() createSolarDataDto: CreateSolarDataDto) {
    return this.solarDataService.create(createSolarDataDto);
  }

  @Get()
  findAll() {
    return this.solarDataService.findAll();
  }

  @Get('last')
  findTheLast() {
    return this.solarDataService.findTheLast();
  }
}
