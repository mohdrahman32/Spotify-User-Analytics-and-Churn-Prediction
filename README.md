# 🎧 Spotify User Analytics & Churn Prediction Project

### 📅 Date: November 2025  
### 👤 Author: Mohammed Abdul Rahman  

---

## 🧠 Overview

This project is an **end-to-end Data Analytics and Machine Learning solution** designed to analyze **Spotify user engagement patterns** and **predict churn probability** using:
- **MySQL** for data extraction & transformation  
- **Python (Pandas, Scikit-learn, Matplotlib, Seaborn)** for data cleaning, model building & analysis  
- **Power BI** for dynamic and interactive dashboards  

---

## 📂 Project Structure

```

Spotify_User_Analytics_Project/
│
├── Spotify_User_Insights_Dashboard.pbix         # Power BI file
├── Spotify_User_Analytics_Final_Report.pdf       # Project documentation (in Doc & Images folder)
├── spotify_churn_dataset.csv                     # Main dataset
├── spotify_cleaned_predictions.xlsx              # ML results exported to Power BI
├── Spotify_User_Analysis_SQL.sql                 # SQL queries used for analysis
├── Spotify_User_EDA_and_Model.ipynb              # Jupyter Notebook for Python part
├── sql_result/                                   # Folder with exported MySQL outputs (CSV)
├── Doc & Images/
│   ├── Spotify_User_Analytics_Final_Report.pdf
│   ├── Dashboard_1_Overview.jpg
│   ├── Dashboard_2_Engagement.jpg
│   ├── Dashboard_3_Churn_Insights.jpg
│   ├── Dashboard_4_Predictive_Insights.jpg
│   ├── Dashboard_5_Documentation.jpg
│
└── world_countries_topo.json                     # Country map data for Power BI

````

---

## 🚀 Steps Followed

### **1️⃣ SQL (Data Extraction & Cleaning)**
- Imported `spotify_churn_dataset.csv` into MySQL
- Cleaned, filtered, and aggregated user-level data
- Exported results as CSV into `sql_result/` folder  

> Example SQL Query:
```sql
SELECT subscription_type, AVG(listening_time) AS avg_listen_time
FROM spotify_users
GROUP BY subscription_type;
````

---

### **2️⃣ Python (EDA & Model Building)**

Performed feature encoding, visualization, and predictive modeling.
Trained a Random Forest Classifier to predict churn probability.

> Example Code Snippet:

```python
from sklearn.ensemble import RandomForestClassifier
model = RandomForestClassifier(random_state=42)
model.fit(X_train, y_train)
y_pred = model.predict(X_test)
```

---

### **3️⃣ Power BI (Visualization & Insights)**

Created **5 professional dashboards**:

| Dashboard               | Focus            | Key Visuals                |
| ----------------------- | ---------------- | -------------------------- |
| 1️⃣ Overview            | KPIs, churn rate | Cards, Donut, Bar          |
| 2️⃣ Engagement          | Listening trends | Area, Scatter, Stacked Bar |
| 3️⃣ Churn Insights      | Churn comparison | Gauge, Bar, Filters        |
| 4️⃣ Predictive Insights | Model outputs    | Funnel, Ribbon, Waterfall  |
| 5️⃣ Documentation       | Project summary  | Buttons, Navigation        |

> 🖼️ **Dashboard Previews:**

<div align="center">
  <img src="Doc. & Images/Dashboard 1.jpg" width="80%">
  <img src="Doc. & Images/Dashboard 2.jpg" width="80%">
  <img src="Doc. & Images/Dashboard 3.jpg" width="80%">
  <img src="Doc. & Images/Dashboard 4.jpg" width="80%">
  <img src="Doc. & Images/Dashboard 5.jpg" width="80%">
</div>

---

## 🧩 Key Power BI Measures (DAX)

```DAX
Total Users = COUNTROWS(spotify_cleaned_predictions)

Churned Users = CALCULATE(
    COUNTROWS(spotify_cleaned_predictions),
    spotify_cleaned_predictions[is_churned] = 1
)

Churn Rate (%) = DIVIDE([Churned Users], [Total Users]) * 100

High Risk Count = COUNTROWS(
    FILTER(spotify_cleaned_predictions,
    spotify_cleaned_predictions[churn_probability] >= 0.5)
)

Actual Churn in High Risk = 
VAR HighSet = FILTER(
    spotify_cleaned_predictions,
    spotify_cleaned_predictions[churn_probability] >= 0.5)
RETURN COUNTROWS(
    FILTER(HighSet,
    spotify_cleaned_predictions[is_churned] = 1))
```

---

## 📊 Final Report

📄 [View Full Project Report (PDF)](Doc.%20&%20Images/Spotify_User_Analytics_Final_Report.pdf)

---

## 🏁 Conclusion

This project integrates **data engineering, analytics, and visualization** to derive actionable insights from Spotify user data.
It demonstrates how structured analytics pipelines can help predict churn, improve engagement, and assist business decision-making.

---

## 💡 Tools & Technologies

* **MySQL**
* **Python (Pandas, Scikit-learn, Matplotlib, Seaborn)**
* **Power BI**
* **DAX**

---

## 🧠 Author

**Mohammed Abdul Rahman**
Data Analyst | Python | SQL | Power BI | Machine Learning
📅 *November 2025*

---

⭐ *If you found this project helpful, give it a star on GitHub!*

```
