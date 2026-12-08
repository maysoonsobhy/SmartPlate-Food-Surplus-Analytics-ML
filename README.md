# SmartPlate — Food Surplus Analytics & Urgency Prediction

End-to-end data analytics and machine learning project for SmartPlate, combining dataset creation, data cleaning, exploratory data analysis, SQL querying, and Power BI reporting with a supervised classification model predicting `Urgency_Level` (`Low`, `Medium`, `High`, `Critical`) and an interactive Streamlit interface.

## Machine Learning & Analytics Highlights
- **Machine Learning (`03_SmartPlate_ML.ipynb`):** Engineers `Shelf_life(days)` from `Expiry_Date` and `Manufacturing_Date`, builds preprocessing pipelines (`SimpleImputer`, `StandardScaler`, `OneHotEncoder` inside `ColumnTransformer` and `Pipeline`), trains a `RandomForestClassifier` on an 80/20 split (`random_state=42`), evaluates results via `classification_report` and a `Confusion Matrix`, and exports the model with `joblib` (`smartplate_model.pkl`).
- **Data & BI Analytics (`01_Data_Creation.ipynb`, `02_Data_Cleaning_and_EDA.ipynb`, `SmartPlate_queries.sql`, `SmartPlate_PowerBI_Dashboard.pbix`):** Covers initial dataset creation, cleaning and exploratory analysis on surplus food inventory, structured SQL queries, and visual reporting in Power BI.
- **Interactive App (`app.py`):** Connects the workflow into a Streamlit application interface.

## Repository Contents
- `01_Data_Creation.ipynb` — Initial SmartPlate dataset creation
- `02_Data_Cleaning_and_EDA.ipynb` — Data cleaning and exploratory data analysis
- `03_SmartPlate_ML.ipynb` — Feature engineering, preprocessing pipeline, `RandomForestClassifier` modeling, evaluation, and export
- `SmartPlate_queries.sql` — SQL analytical queries
- `SmartPlate_PowerBI_Dashboard.pbix` — Power BI dashboard report
- `app.py` — Streamlit application interface

## Tech Stack
- Python (`pandas`, `numpy`, `scikit-learn`, `matplotlib`, `seaborn`, `joblib`, `streamlit`)
- SQL
- Power BI
