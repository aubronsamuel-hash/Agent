import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { GraphQLModule } from '@nestjs/graphql';
import { ApolloDriverConfig } from '@nestjs/apollo';
import { typeOrmConfig } from './config/typeorm.config';
import { graphqlConfig } from './config/graphql.config';
import { BillingModule } from './modules/billing/billing.module';
import { AiModule } from './modules/ai/ai.module';
import { ContractsModule } from './modules/contracts/contracts.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    TypeOrmModule.forRootAsync({
      useFactory: () => typeOrmConfig,
    }),
    GraphQLModule.forRoot<ApolloDriverConfig>(graphqlConfig),
    BillingModule,
    AiModule,
    ContractsModule,
  ],
})
export class AppModule {}
