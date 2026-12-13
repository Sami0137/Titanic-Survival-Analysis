# Titanic Survival Analysis — SQL & Machine Learning

An end-to-end data analytics and machine learning project combining PostgreSQL-based data analysis with Python-based exploratory data analysis, feature engineering, predictive modelling and model evaluation.

The project investigates passenger survival patterns from the Titanic disaster using SQL and develops machine learning classifiers to predict passenger survival.

---

## Project Overview

This project is divided into two major components:

**1. SQL Analysis — PostgreSQL**

Designed a relational database and performed structured data analysis using SQL. The analysis covers passenger demographics, survival patterns, missing values, family sizes, ticket fares and passenger classes. Advanced SQL techniques were also implemented, including joins, CTEs, subqueries, window functions, views and indexing.

**2. Machine Learning — Python**

Performed exploratory data analysis, data preprocessing, feature engineering and predictive modelling using Scikit-learn. Logistic Regression and Random Forest classifiers were trained and evaluated to identify the better-performing model.

## Dataset

**Source:** [Kaggle — Titanic: Machine Learning from Disaster](https://www.kaggle.com/competitions/titanic/data)

The project uses the three original Kaggle competition files:

| Dataset | Records | Description |
|---|---:|---|
| `train.csv` | 891 | Passenger information with survival labels |
| `test.csv` | 418 | Passenger information without survival labels |
| `gender_submission.csv` | 418 | Kaggle baseline predictions |

The labelled training dataset is used for SQL analysis, machine learning training and validation. The unlabelled test dataset is used to generate final survival predictions.

**Note:** The original Kaggle CSV files and intermediate processed passenger datasets are excluded from this repository. Download the original files from Kaggle and place them in `data/raw/` before running the notebooks.

---

## Technologies Used

### Database and SQL
- PostgreSQL 18
- pgAdmin 4
- SQL

### Programming and Machine Learning
- Python 3.12
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- Jupyter Notebook
- Joblib

### Development Environment
- Visual Studio Code
- Git and GitHub

---

## Project Structure

```text
Titanic-Survival-Analysis/
│
├── data/
│   └── raw/                       # Original Kaggle datasets (not tracked)
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_data_validation.sql
│   ├── 03_exploratory_analysis.sql
│   ├── 04_missing_value_analysis.sql
│   ├── 05_demographic_analysis.sql
│   ├── 06_advanced_sql_analysis.sql
│   ├── 07_window_functions.sql
│   ├── 08_views.sql
│   ├── 09_view_validation.sql
│   ├── 10_indexes_performance.sql
│   ├── 11_joins_analysis.sql
│   ├── 12_final_sql_analysis.sql
│   └── 13_final_database_audit.sql
│
├── notebooks/
│   ├── 01_Exploratory_Data_Analysis.ipynb
│   ├── 02_Data_Preprocessing.ipynb
│   ├── 03_Model_Training.ipynb
│   └── 04_Model_Evaluation.ipynb
│
├── models/
│   ├── logistic_regression.pkl
│   ├── logistic_regression_final.pkl
│   └── random_forest.pkl
│
├── outputs/
│   ├── model_comparison.csv
│   ├── titanic_submission.csv
│   └── processed/                  # Generated locally (not tracked)
│
├── src/
├── visualizations/
│
├── .gitignore
└── README.md
```

---

# Part 1 — SQL Analysis Using PostgreSQL

A PostgreSQL database named `titanic_db` was created with two relational tables:

| Table | Records | Columns |
|---|---:|---:|
| `train_passengers` | 891 | 12 |
| `test_passengers` | 418 | 11 |

Database constraints include primary keys, NOT NULL constraints and CHECK constraints to maintain data integrity.

### SQL Concepts Implemented

The SQL analysis consists of 13 scripts covering the following concepts:

**Database Design and Data Validation**
- CREATE DATABASE and CREATE TABLE
- Primary Keys and data constraints
- Data import and validation
- COUNT(), COUNT(DISTINCT)
- MIN() and MAX()

**Data Exploration and Analysis**
- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- COUNT(), SUM(), AVG(), MIN() and MAX()
- CASE WHEN
- COALESCE()
- NULL handling and missing-value analysis
- UNION ALL

**Advanced SQL**
- Subqueries
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- RANK() and DENSE_RANK()
- PARTITION BY
- LAG() and LEAD()

**Database Operations**
- INNER JOIN
- LEFT JOIN
- SELF JOIN
- EXISTS
- CREATE OR REPLACE VIEW
- CREATE INDEX
- B-tree indexing
- EXPLAIN ANALYZE
- Query execution plan analysis

### Key SQL Findings

The following findings were obtained from the 891 labelled training records:

| Analysis | Result |
|---|---:|
| Total passengers | 891 |
| Survivors | 342 |
| Non-survivors | 549 |
| Overall survival rate | 38.38% |
| Female passenger survival rate | 74.20% |
| Male passenger survival rate | 18.89% |
| First-class survival rate | 62.96% |
| Second-class survival rate | 47.28% |
| Third-class survival rate | 24.24% |

### Missing Value Analysis

SQL queries were used to identify missing values in important passenger attributes.

| Feature | Missing Records | Missing Percentage |
|---|---:|---:|
| Age | 177 | 19.87% |
| Cabin | 687 | 77.10% |
| Embarked | 2 | 0.22% |
| Fare | 0 | 0.00% |

The analysis helped identify data-quality issues before machine learning preprocessing.

### Query Performance Analysis

A composite B-tree index was created on the training passenger table:

```sql
CREATE INDEX idx_train_pclass_fare
ON public.train_passengers (pclass, fare DESC);
```

`EXPLAIN ANALYZE` was used to investigate query execution plans before and after indexing.

The experiment demonstrated a change from a sequential scan followed by sorting to an index scan for the selected query on the local PostgreSQL installation.

---

# Part 2 — Machine Learning Using Python

The Machine Learning component consists of four Jupyter Notebooks.

### 1. Exploratory Data Analysis

**Notebook:** `01_Exploratory_Data_Analysis.ipynb`

Performed exploratory data analysis using Pandas, NumPy, Matplotlib and Seaborn.

Analysis included:
- Dataset dimensions and structure
- Descriptive statistics
- Missing-value identification
- Duplicate record detection
- Passenger survival distribution
- Survival patterns by gender
- Survival patterns by passenger class
- Passenger age distribution
- Correlation heatmap
- Age distribution by survival status

### 2. Data Preprocessing and Feature Engineering

**Notebook:** `02_Data_Preprocessing.ipynb`

Performed preprocessing and feature engineering to prepare the datasets for classification.

The following features were created:

| Feature | Description |
|---|---|
| Title | Extracted from passenger names |
| FamilySize | SibSp + Parch + 1 |
| IsAlone | Identifies passengers travelling alone |
| Deck | Extracted from cabin information |

Eleven features were selected for modelling:

```text
Pclass
Sex
Age
SibSp
Parch
Fare
Embarked
Title
FamilySize
IsAlone
Deck
```

Missing values were identified in both training and testing datasets.

The original datasets were preserved, with preprocessing performed separately.

### 3. Model Training

**Notebook:** `03_Model_Training.ipynb`

Two classification algorithms were trained and compared:

**Logistic Regression**
- Used as the baseline classification model.
- Numerical features were imputed using median values and standardised.
- Categorical features were imputed using the most frequent values and encoded using OneHotEncoder.

**Random Forest Classifier**
- Implemented using an ensemble of decision trees.
- Trained with 300 estimators.
- Maximum tree depth set to 8.
- Random state set to 42.

A stratified 80:20 training-validation split was used with `random_state=42`.

Scikit-learn preprocessing pipelines were used to avoid fitting preprocessing transformations on validation data.

### 4. Model Evaluation

**Notebook:** `04_Model_Evaluation.ipynb`

Both models were evaluated using:

- Accuracy
- Precision
- Recall
- F1-score
- ROC-AUC
- Confusion matrices
- ROC curves

### Model Performance Comparison

The following results were obtained on the 179-record holdout validation set:

| Evaluation Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | **84.36%** | 81.56% |
| Precision | **82.54%** | 82.14% |
| Recall | **75.36%** | 66.67% |
| F1-score | **78.79%** | 73.60% |
| ROC-AUC | **87.17%** | 84.66% |

**Final Model Selection: Logistic Regression**

Logistic Regression achieved better performance across all five evaluation metrics and was selected as the final predictive model.

Feature coefficients were also examined to understand the direction and magnitude of the model's learned relationships with passenger survival.

The selected Logistic Regression pipeline was subsequently retrained using all 891 labelled training records.

**Note:** These figures represent holdout validation performance. They are not Kaggle test-set accuracy figures, because the actual survival labels for Kaggle's 418 test passengers are not provided.

---

## Final Predictions

The final Logistic Regression model generated survival predictions for all 418 passengers in the Kaggle test dataset.

The generated submission file is:

`outputs/titanic_submission.csv`

The file contains:

| Column | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Predicted survival (0 or 1) |

### Prediction Validation

| Validation Check | Result |
|---|---:|
| Total predictions | 418 |
| Unique passenger IDs | 418 |
| Predicted non-survivors | 250 |
| Predicted survivors | 168 |
| Missing predictions | 0 |
| Invalid prediction values | 0 |

All final submission validation checks passed.

---

# Installation and Usage

## 1. Download the Dataset

Download the original Titanic competition dataset from:

[Kaggle — Titanic: Machine Learning from Disaster](https://www.kaggle.com/competitions/titanic/data)

Extract the downloaded files and place them inside:

```text
data/raw/
```

The directory should contain:

```text
train.csv
test.csv
gender_submission.csv
```

## 2. Set Up PostgreSQL

Install PostgreSQL and pgAdmin 4.

Create a database named:

```sql
CREATE DATABASE titanic_db;
```

Connect to `titanic_db` and execute:

```text
sql/01_create_tables.sql
```

Import the CSV files into their respective tables using pgAdmin's Import/Export Data functionality.

- `train.csv` → `train_passengers`
- `test.csv` → `test_passengers`

Use CSV format, UTF8 encoding and Header enabled.

Execute the remaining SQL scripts in numerical order, from `02_data_validation.sql` through `13_final_database_audit.sql`.

The database creation script is intended for a fresh database and should not be rerun against an existing database containing these tables.

## 3. Install Python Dependencies

Python 3.12 is recommended.

Install the required packages:

```bash
python -m pip install pandas numpy matplotlib seaborn scikit-learn jupyter notebook ipykernel joblib
```

## 4. Run the Jupyter Notebooks

Open the project folder in Visual Studio Code.

Install the Microsoft Python and Jupyter extensions and select your Python interpreter.

Execute the notebooks in the following order:

1. `01_Exploratory_Data_Analysis.ipynb`
2. `02_Data_Preprocessing.ipynb`
3. `03_Model_Training.ipynb`
4. `04_Model_Evaluation.ipynb`

Run the cells sequentially.

The preprocessing notebook generates intermediate datasets in `outputs/processed/`, which are used by the subsequent training and evaluation notebooks.

The final evaluation notebook saves the selected model and generates the Kaggle submission CSV.

---

## Project Outcomes

- Designed and populated a relational PostgreSQL database containing 1,309 Titanic passenger records.
- Developed 13 SQL scripts demonstrating fundamental and advanced SQL concepts.
- Performed passenger survival, demographic, fare and missing-value analysis.
- Implemented SQL views, joins, CTEs, window functions and indexing.
- Conducted exploratory data analysis using Python.
- Performed feature engineering and missing-value preprocessing.
- Trained and compared Logistic Regression and Random Forest classifiers.
- Achieved 84.36% validation accuracy and 87.17% ROC-AUC with Logistic Regression.
- Generated and validated survival predictions for all 418 Kaggle test passengers.

---

## Acknowledgements

Dataset provided by [Kaggle — Titanic: Machine Learning from Disaster](https://www.kaggle.com/competitions/titanic/data).

Developed as an educational portfolio project to demonstrate practical skills in SQL, PostgreSQL, data analytics and machine learning.
