import { Prop, Schema, SchemaFactory } from "@nestjs/mongoose";

@Schema()
export class SolarData{
    @Prop({required: true})
    luz: number;

    @Prop({required: true})
    energia: number;

    @Prop({required: true})
    timestamp: Date;
}

export const SolarDataSchema = SchemaFactory.createForClass(SolarData);