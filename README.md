# 🎬 Netflix Data Analysis Project

## 📌 Project Objective
This project analyzes Netflix movies and TV shows data to understand content distribution, trends, and patterns. The analysis was performed using SQL for data transformation, Excel for preprocessing, and Power BI for data visualization.

---

## 🛠 Tools Used
- MySQL – Data extraction and transformation using SQL queries
- Excel – Data cleaning and preprocessing
- Power BI – Interactive dashboard creation and visualization

---

## 📂 Dataset Description
The dataset contains information about Netflix titles including:
- Show ID
- Title
- Type (Movie / TV Show)
- Release Year
- Rating
- Country
- Genre (listed_in)
- Director
- Cast
- Description

Multiple columns for genre, country, director, and cast were normalized into separate tables using SQL.

---

## 🧮 Data Transformation using SQL
The original dataset had multiple columns such as `listed_in_1`, `listed_in_2`, `country_1` to `country_12`, `director_1` to `director_13`, and `cast_1` to `cast_50`.

Using SQL, these columns were transformed into structured tables:
- `netflix_listed_in` – Genre/category-wise data
- `countries_released` – Country-wise data
- `netflix_directors` – Director-wise data
- `netflix_cast` – Cast-wise data

This normalization helped in easier analysis and better visualization in Power BI.

---

## 📊 Key Analysis & Features
- Movies vs TV Shows distribution
- Top 10 Genres on Netflix
- Top 10 Countries with most content
- Shows by Rating category
- Content trend by Release Year
- Individual title details (description, cast, director, country, rating)

---

## 📁 Project Files

### 📄 Data Files (CSV)
- `netflix_titles.csv` – Main dataset
- `cast.csv` – Cast details
- `country.csv` – Country details
- `directors.csv` – Director details
- `listedin.csv` – Genre/category details
- `description.csv` – Show descriptions

### 🧮 SQL File
- `sql_queries.sql` – SQL queries used for data transformation and analysis

### 📊 Power BI Dashboard
- `netflixdashboard.pbix` – Power BI dashboard file

### 🖼 Dashboard Images
- `overview_dashboard.png` – Overview dashboard
- `single_title_view_dashboard.png` – Single title detail view

---

## 📷 Dashboard Preview

### 🔹 Overview Dashboard
![Overview Dashboard](overview_dashboard.png)

### 🔹 Single Title View
![Single Title View](single_title_view_dashboard.png)

---

## 🔍 Sample SQL Query

```sql
SELECT category, COUNT(*) AS total_titles
FROM netflix_data.netflix_listed_in
GROUP BY category
ORDER BY total_titles DESC
LIMIT 10;
