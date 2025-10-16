import knex from 'knex';

const db = knex({
    client: 'pg',
    connection: {
        host: 'aws-1-us-east-2.pooler.supabase.com',
        port: 5432,
        database: 'postgres',
        user: 'postgres.oijbvkicnkhygerjphyk',
        password: 'web_programing_ute',
        pool: { min: 0, max: 15 }
    }
});   

export default db;
