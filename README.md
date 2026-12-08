# SmartPlate — Food Surplus Analytics & Urgency Prediction

End-to-end data analytics and machine learning project for SmartPlate, covering dataset creation, data cleaning and exploratory analysis, SQL querying, Power BI reporting, urgency-level prediction (`urgency_level`), and an interactive Streamlit application.

## Project Workflow
- **Data Creation (`01_Data_Creation.ipynb`):** Generates and structures the initial SmartPlate dataset from scratch.
- **Data Cleaning & EDA (`02_Data_Cleaning_and_EDA.ipynb`):** Cleans data quality issues and explores key patterns, distributions, and food surplus behavior.
- **Machine Learning (`03_SmartPlate_ML.ipynb`):** Builds, trains, and evaluates a classification model predicting `urgency_level`.
- **SQL Analytics (`SmartPlate_queries.sql`):** Runs structured SQL queries to extract trends, aggregations, and operational insights.
- **Business Intelligence (`SmartPlate_PowerBI_Dashboard.pbix`):** Visualizes key metrics and trends through an interactive Power BI report.
- **Web Application (`app.py`):** Provides an interactive Streamlit interface for exploring predictions and project outputs.

## Repository Contents
- `01_Data_Creation.ipynb` — Initial dataset generation pipeline
- `02_Data_Cleaning_and_EDA.ipynb` — Data cleaning and exploratory data analysis
- `03_SmartPlate_ML.ipynb` — Machine learning model development for `urgency_level`
- `SmartPlate_queries.sql` — SQL analytical queries
- `SmartPlate_PowerBI_Dashboard.pbix` — Power BI dashboard file
- `app.py` — Streamlit application script

## Tools Used
- Python (`pandas`, `numpy`, `matplotlib`, `seaborn`, `scikit-learn`, `streamlit`)
- SQL
- Power BI
