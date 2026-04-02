import { IsNumber, IsDate } from 'class-validator';

export class CreateSolarDataDto {
    @IsNumber()
    luz: number;

    @IsNumber()
    energia: number;

    @IsDate()
    timestamp: Date;
}
