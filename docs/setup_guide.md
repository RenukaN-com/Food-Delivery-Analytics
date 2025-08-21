# Setup Guide

## 1. Create Database

CREATE DATABASE food_delivery_analytics;
USE food_delivery_analytics;

## 2. Run Scripts in Order

source database/schema.sql;
source database/sample_data.sql;
source database/indexes.sql;
source database/views.sql;
source queries/business_analytics.sql;

## 3. Verify

SHOW TABLES;
SELECT \* FROM vw_live_status;

undefined
