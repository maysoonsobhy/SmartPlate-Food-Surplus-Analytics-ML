# Import Streamlit for the web UI, pandas for input DataFrame creation, and joblib to load the trained model
import joblib
import pandas as pd
import streamlit as st

# Configure page title and display the main application heading
st.set_page_config(page_title="SmartPlate — Urgency Predictor")
st.title("SmartPlate — Urgency Level Predictor")

# Load the saved scikit-learn classification pipeline
model = joblib.load("smartplate_model.pkl")

# Collect user inputs matching the exact 6 features used during model training
price_per_unit = st.number_input("Price Per Unit", min_value=0.0, value=25.0)
unit = st.text_input("Unit", value="kg")
surplus_reason = st.text_input("Surplus Reason", value="Overstock")
shelf_life_days = st.number_input("Shelf Life (days)", min_value=0.0, value=3.0)
store_name = st.text_input("Store Name", value="Store A")
store_location = st.text_input("Store Location", value="Cairo")

# Build a single-row DataFrame on button click, predict urgency level, and display the result
if st.button("Predict Urgency"):
    input_df = pd.DataFrame([{
        "Price_Per_Unit": price_per_unit,
        "Unit": unit,
        "Surplus_Reason": surplus_reason,
        "Shelf_life(days)": shelf_life_days,
        "Store_Name": store_name,
        "Store_Location": store_location,
    }])
    pred = model.predict(input_df)[0]
    st.success(f"Predicted Urgency Level: {pred}")