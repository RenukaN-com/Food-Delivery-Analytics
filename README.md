# Food Delivery Analytics SQL Project

## Overview

This project is a SQL-only analytics system for a food delivery platform like Swiggy/Zomato.  
It includes:

- Normalized 8-table schema (3rd Normal Form)
- Sample data
- Performance indexes
- Analytical views
- Advanced business queries

## Features

- Analyze order trends & peak hours
- Driver performance tracking
- Restaurant & customer behavior insights
- Real-time analytics using SQL views

## How to Run

1. Create MySQL database:
   CREATE DATABASE food_delivery_analytics;
   USE food_delivery_analytics;

2. Run scripts in order:
   source database/schema.sql;
   source database/sample_data.sql;
   source database/indexes.sql;
   source database/views.sql;
   source queries/business_analytics.sql;

## Technologies

MySQL, Window Functions, Views, Indexing
