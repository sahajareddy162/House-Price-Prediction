# House Price Prediction using Machine Learning, SQL, and Power BI

## Project Overview

This project aims to predict house sale prices using Machine Learning and Deep Learning techniques. It showcases a complete data analytics process that includes data cleaning, feature engineering, model development, database analysis, and business intelligence reporting.

The goal is to create a predictive model that estimates house prices for new properties while demonstrating skills in Python, SQL, Machine Learning, and Power BI.

---

## Dataset Link

https://www.kaggle.com/competitions/house-prices-advanced-regression-techniques/data

---

## Project Objectives

* Clean and prepare real-world housing data.
* Conduct exploratory data analysis and feature engineering.
* Build and compare multiple machine learning models.
* Improve model performance with hyperparameter tuning.
* Predict house prices for new data.
* Show SQL data cleaning and analysis skills.
* Create an interactive Power BI dashboard for business insights.

---

## Tools & Technologies

### Programming & Machine Learning

* Python
* Google Colab
* Pandas
* NumPy
* Scikit-Learn
* TensorFlow / Keras

### Database

* MySQL

### Data Visualization

* Power BI Desktop

---

# Dataset Information

The dataset includes various residential property attributes such as:

* Sale Price
* Lot Area
* Overall Quality
* Year Built
* Garage Information
* Number of Rooms
* Neighborhood
* Living Area
* Basement Features
* Property Condition, etc.

Target Variable:

* **SalePrice**

---

# Python Data Preparation

The dataset was cleaned and transformed using Python in Google Colab.

### Data Cleaning Activities

* Handling missing values
* Replacing null values
* Removing inconsistencies
* Checking for duplicate records
* Converting data types
* Preprocessing features

### Feature Engineering

* Label Encoding
* One-Hot Encoding
* Feature Selection

### Data Splitting

* Train-Test Split

---

# Exploratory Data Analysis

We used several techniques to understand feature relationships and identify important variables:

### Correlation Analysis

* Correlation Matrix
* Heatmaps
* Feature Relationship Analysis

### Feature Selection Methods

* Correlation-based Feature Selection
* Recursive Feature Elimination (RFE)
* Lasso Regression

These methods helped to identify the most important variables affecting house prices.

---

# Machine Learning Models Implemented

We trained and evaluated the following traditional machine learning algorithms:

### 1. Linear Regression

* Baseline predictive model

### 2. Decision Tree Regressor

* Captures non-linear relationships

### 3. Random Forest Regressor

* Ensemble learning approach
* Improved prediction stability

### 4. Gradient Boosting Regressor

* Sequential boosting technique
* Delivered the best overall performance

---

# Hyperparameter Tuning

To enhance model performance, we applied Grid Search Cross Validation.

### Optimization Technique

* GridSearchCV

This process helped identify the best parameter combinations for the final model.

---

# Deep Learning Model

We also developed and evaluated a Deep Learning model for comparison with traditional machine learning algorithms.

### Deep Learning Workflow

* Neural Network Construction
* Training and Validation
* Performance Evaluation

While we explored deep learning, the traditional Gradient Boosting Regressor showed better performance on both training and testing datasets.

---

# Final Model Selection

### Selected Model:

**Gradient Boosting Regressor**

### Reason for Selection:

* Highest prediction accuracy
* Strong performance on both training and testing datasets
* Better ability to generalize
* Reliable predictions on new data

This final model was used to predict house prices for new property records.

---

# SQL Analysis (MySQL)

To show database and SQL skills, we imported the dataset into MySQL and cleaned it again separately.

### SQL Data Cleaning Tasks

* Handling missing values
* Data validation
* Data standardization
* Data quality checks

### SQL Concepts Demonstrated

* SELECT Statements
* Filtering
* Sorting
* Aggregate Functions
* GROUP BY
* HAVING
* CASE Statements
* Window Functions
* Common Table Expressions (CTEs)
* Subqueries
* Views
* Indexes

### Note

Since the project uses a single-table dataset, JOIN operations were not needed.

---

# Power BI Dashboard

We connected Power BI directly to the MySQL House Price Prediction database.

### Dashboard Features

The report has **6 interactive pages** including:

* Overview
* Neighborhood Analysis
* Property Analysis
* Sales Trends
* Top & Bottom Houses
* Price Drivers & Insights

### Power BI Skills Demonstrated

* Data Connectivity
* Data Modeling
* DAX Measures
* Interactive Visualizations
* KPI Reporting
* Drill-through Analysis
* Dashboard Design

---

# Project Workflow

1. Data Collection
2. Data Cleaning with MySQL and Python
3. Feature Engineering
4. Exploratory Data Analysis
5. Feature Selection
6. Machine Learning Model Training
7. Hyperparameter Tuning
8. Deep Learning Model Development
9. Model Evaluation
10. Final Model Selection
11. SQL Data Cleaning & Analysis
12. Power BI Dashboard Development

---

# Key Skills Demonstrated

### Data Analytics

* Data Cleaning
* Data Transformation
* Exploratory Data Analysis
* Feature Engineering

### Machine Learning

* Regression Modeling
* Model Evaluation
* Feature Selection
* Hyperparameter Tuning

### Deep Learning

* Neural Networks
* Model Training and Validation

### SQL

* Data Cleaning
* Analytical Queries
* Window Functions
* CTEs
* Views

### Power BI

* Data Modeling
* DAX
* Dashboard Development
* Data Visualization

---

# Project Outcome

I successfully developed a house price prediction system that estimates property prices using machine learning techniques. Out of all tested methods, the Gradient Boosting Regressor achieved the highest accuracy and was chosen as the final model. The project also showcases complete data analytics skills through Python, SQL, and Power BI integration.
