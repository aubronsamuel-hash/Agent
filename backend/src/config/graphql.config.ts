import { ApolloDriverConfig } from '@nestjs/apollo';
import { ApolloDriver } from '@nestjs/apollo';

export const graphqlConfig: ApolloDriverConfig = {
  driver: ApolloDriver,
  autoSchemaFile: 'src/schema.gql',
  sortSchema: true,
  playground: true,
  context: ({ req, res }) => ({ req, res }),
  uploads: false,
};
