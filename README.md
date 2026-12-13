\# Titanic Survival Analysis — SQL \& Machine Learning



An end-to-end data analytics and machine learning project using the Titanic passenger dataset. This project combines PostgreSQL-based data analysis with Python-based exploratory data analysis, feature engineering and predictive modelling.



\## Project Overview



The objective is to analyse passenger survival patterns and develop machine learning models to predict whether a passenger survived the Titanic disaster.



The project is divided into two major components:



\- \*\*SQL Analysis:\*\* Database design, data validation, exploratory queries, demographic analysis, advanced SQL operations and query performance analysis using PostgreSQL.

\- \*\*Machine Learning:\*\* Data preprocessing, feature engineering, model training, evaluation and survival prediction using Python and Scikit-learn.



\## Dataset



Source: \[Kaggle — Titanic: Machine Learning from Disaster](https://www.kaggle.com/competitions/titanic/data)



The project uses three files:



| Dataset | Records | Description |

|---|---:|---|

| train.csv | 891 | Passenger records with survival labels |

| test.csv | 418 | Passenger records without survival labels |

| gender\_submission.csv | 418 | Kaggle baseline predictions |



The training dataset is used for SQL analysis, model training and validation. The test dataset is used to generate final predictions.



\## Technologies Used



\*\*Database and SQL\*\*

\- PostgreSQL 18

\- pgAdmin 4

\- SQL



\*\*Programming and Machine Learning\*\*

\- Python 3.12

\- Pandas

\- NumPy

\- Matplotlib

\- Seaborn

\- Scikit-learn

\- Jupyter Notebook

\- Joblib

\- SQLAlchemy

\- Psycopg2



\*\*Development Environment\*\*

\- Visual Studio Code

\- Jupyter Notebook



\## Project Structure



```text

Titanic-Survival-Analysis/

│

├── data/

│   └── raw/

│

├── sql/

│   ├── 01\_create\_tables.sql

│   ├── 02\_data\_validation.sql

│   ├── 03\_exploratory\_analysis.sql

│   ├── 04\_missing\_value\_analysis.sql

│   ├── 05\_demographic\_analysis.sql

│   ├── 06\_advanced\_sql\_analysis.sql

│   ├── 07\_window\_functions.sql

│   ├── 08\_views.sql

│   ├── 09\_view\_validation.sql

│   ├── 10\_indexes\_performance.sql

│   ├── 11\_joins\_analysis.sql

│   ├── 12\_final\_sql\_analysis.sql

│   └── 13\_final\_database\_audit.sql

│

├── notebooks/

│   ├── 01\_Exploratory\_Data\_Analysis.ipynb

│   ├── 02\_Data\_Preprocessing.ipynb

│   ├── 03\_Model\_Training.ipynb

│   └── 04\_Model\_Evaluation.ipynb

│

├── models/

│   ├── logistic\_regression.pkl

│   ├── random\_forest.pkl

│   └── logistic\_regression\_final.pkl

│

├── outputs/

│   ├── model\_comparison.csv

│   ├── titanic\_submission.csv

│   └── processed/

│

├── src/

├── visualizations/

├── README.md

└── .gitignore

```



\## SQL Analysis — PostgreSQL



The SQL component consists of 13 scripts covering database creation, validation and analytical operations.



\### SQL Concepts Implemented



\- Database and table creation

\- Primary keys and constraints

\- Data import and validation

\- SELECT, WHERE and ORDER BY

\- GROUP BY and HAVING

\- Aggregate functions: COUNT, SUM, AVG, MIN and MAX

\- CASE WHEN and COALESCE

\- NULL and missing-value analysis

\- Subqueries and Common Table Expressions (CTEs)

\- Window functions: ROW\_NUMBER, RANK and DENSE\_RANK

\- PARTITION BY, LAG and LEAD

\- INNER JOIN, LEFT JOIN and SELF JOIN

\- EXISTS and UNION ALL

\- Database views

\- B-tree indexes

\- EXPLAIN ANALYZE and query performance investigation



\### Key SQL Findings



| Analysis | Result |

|---|---:|

| Total training passengers | 891 |

| Total survivors | 342 |

| Overall survival rate | 38.38% |

| Female passenger survival rate | 74.20% |

| Male passenger survival rate | 18.89% |

| First-class survival rate | 62.96% |

| Second-class survival rate | 47.28% |

| Third-class survival rate | 24.24% |



Missing-value analysis identified:

\- Age: 177 missing values

\- Cabin: 687 missing values

\- Embarked: 2 missing values

\- Fare: 0 missing values in the training dataset



\## Machine Learning Workflow



\### 1. Exploratory Data Analysis



Performed exploratory analysis using Pandas, NumPy, Matplotlib and Seaborn.



Analysed:

\- Passenger survival distribution

\- Gender and survival relationships

\- Passenger class distribution

\- Age distribution

\- Missing values

\- Feature correlations



\### 2. Data Preprocessing and Feature Engineering



Created additional features:



\- Title extracted from passenger names

\- FamilySize calculated using SibSp and Parch

\- IsAlone to identify passengers travelling alone

\- Deck extracted from cabin information



Selected 11 features for modelling.



Missing numerical values were handled using median imputation, while categorical missing values were handled using most-frequent imputation within Scikit-learn pipelines.



Categorical features were encoded using OneHotEncoder.



\### 3. Model Training



Two classification models were trained:



1\. Logistic Regression

2\. Random Forest Classifier



The training data was divided using an 80:20 stratified training-validation split with random\_state=42.



\### 4. Model Evaluation



Models were evaluated using:



\- Accuracy

\- Precision

\- Recall

\- F1-score

\- ROC-AUC

\- Confusion matrices

\- ROC curves



\### Model Comparison



| Evaluation Metric | Logistic Regression | Random Forest |

|---|---:|---:|

| Accuracy | \*\*84.36%\*\* | 81.56% |

| Precision | \*\*82.54%\*\* | 82.14% |

| Recall | \*\*75.36%\*\* | 66.67% |

| F1-score | \*\*78.79%\*\* | 73.60% |

| ROC-AUC | \*\*87.17%\*\* | 84.66% |



Logistic Regression achieved better results across all five validation metrics and was selected as the final model.



The selected model was subsequently retrained using all 891 labelled training records.



These metrics represent holdout validation performance, not accuracy measured against the unlabelled Kaggle test dataset.



\## Final Predictions



The selected Logistic Regression model generated predictions for all 418 passengers in the Kaggle test dataset.



The final submission file is:



`outputs/titanic\_submission.csv`



The submission contains:

\- 418 passenger records

\- PassengerId

\- Survived (0 or 1)



All final prediction validation checks passed, including unique passenger IDs and missing-value checks.



\## How to Run the Project



\### 1. Download the Dataset



Download the Titanic dataset from the \[official Kaggle competition page](https://www.kaggle.com/competitions/titanic/data).



Place the three CSV files inside:



`data/raw/`



\### 2. Set Up PostgreSQL



Install PostgreSQL and pgAdmin 4.



Create a database named:



`titanic\_db`



Execute `01\_create\_tables.sql` using pgAdmin Query Tool.



Import `train.csv` into `train\_passengers` and `test.csv` into `test\_passengers` using pgAdmin's Import/Export Data functionality.



Execute the remaining SQL scripts in numerical order.



\### 3. Install Python Dependencies



Python 3.12 or a compatible version is recommended.



Install the required packages:



```bash

python -m pip install pandas numpy matplotlib seaborn scikit-learn jupyter notebook ipykernel joblib sqlalchemy psycopg2-binary

```



\### 4. Run the Jupyter Notebooks



Open the project folder in Visual Studio Code and select the appropriate Python kernel.



Execute the notebooks in the following order:



1\. `01\_Exploratory\_Data\_Analysis.ipynb`

2\. `02\_Data\_Preprocessing.ipynb`

3\. `03\_Model\_Training.ipynb`

4\. `04\_Model\_Evaluation.ipynb`



Each notebook contains individual code cells and outputs.



\## Project Outcomes



\- Designed a PostgreSQL database containing separate training and testing passenger tables.

\- Performed structured SQL analysis using 13 SQL scripts.

\- Created analytical database views and investigated index-based query execution.

\- Performed exploratory data analysis and feature engineering.

\- Trained and compared Logistic Regression and Random Forest classifiers.

\- Selected Logistic Regression based on holdout validation results.

\- Generated a valid 418-record Kaggle prediction file.



\## Acknowledgements



Dataset: Kaggle — Titanic: Machine Learning from Disaster.



This project was developed for educational purposes to demonstrate practical SQL, data analytics and machine learning skills.

