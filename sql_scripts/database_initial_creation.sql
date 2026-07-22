/*
This script creates the initial database and the three schemas/layers
bronze, silver and gold. The query is not meant to be run in one go.
Everytime there is a ; it means it is a different query, and the queries
were ran in the order they are written
*/

USE master; -- to be sure we are out of any database we might have been using before

CREATE DATABASE Larviva;

USE Larviva; -- to change to the newly created database

--Create the schemas

CREATE SCHEMA bronze;

CREATE SCHEMA silver;

CREATE SCHEMA gold;
