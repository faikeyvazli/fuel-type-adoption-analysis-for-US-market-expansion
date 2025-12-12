**Fuel Type Adoption Analysis for a US Market Expansion**

Your project is framed as:


This focuses on:

	Consumer demand

	Adoption trends

	Sales/registration data

	Growth rates

	Segment trends

	Regional differences


Overview

A car company plans to expand operations in the US and wants to make data-driven decisions 
about which fuel types (ICE, hybrid, or electric) to prioritize.This project analyzes 
historical adoption trends, regional preferences, and segment-level differences to provide 
actionable recommendations for production, inventory, and marketing strategy.

Focus: Compare hybrid (HEV/PHEV) and electric (BEV) adoption relative to traditional ICE 
vehicles across the US.

**Business Problem**

The company faces a strategic challenge:

	Misalignment between production and consumer preferences can lead to unsold inventory or missed revenue opportunities.

	Adoption rates of hybrids and EVs vary by region and vehicle segment.

	Forecasting future demand is crucial to optimize production, marketing, and resource allocation.

Objective: Provide a data-driven solution to identify the most preferred fuel types, 
fast-growing segments, and high-potential regions.

Business Questions

**1. How have ICE, hybrid, and electric vehicle sales evolved over the past 5–10 years in the US?**
To answer this question, we need the following:
- [ ] market share analysis (the % of total sales each drivetrain represent per month or year)
- [ ] YoY ((Current Month / Same Month Last Year) - 1)
- [ ] Rolling average for smoothing

The role of a rolling average is to smooth out short-term fluctuations in data to reveal 
underlying long-term trends. By calculating a series of averages of different subsets of the 
data over time, it creates a clearer picture of trends in metrics like stock prices, sales 
figures, or user behavior, making it easier to spot significant shifts

- [ ] 


- Which regions show higher adoption of hybrids and EVs? What key factors, such as state 
incentives or weather patterns, correlate with higher adoption rates of EVs and hybrids?

- Which vehicle segments (sedans, SUVs, trucks) are driving hybrid or EV growth?
- What is the hybrid-to-EV adoption ratio across regions and segments?
- What are the projected adoption trends for each fuel type over the next 3–5 years?
- Based on trends, which fuel types should the company focus on to maximize sales and market share?

Data Sources

	US EPA Fuel Economy Data (vehicle type, fuel type, mpg, emissions, and sales/registrations)

	EPA Fuel Economy Data

	US Vehicle Registration Data (optional) – state-level registrations by fuel type

Segment info (e.g., SUV, sedan, truck) available from EPA dataset

Optional: Google Trends for consumer interest in hybrids vs EVs

**Metrics & How They Are Measured**

   1. Adoption Rate by Fuel Type: (Sales of Fuel Type / Total Vehicle Sales) - Measures the market
      penetration of each fuel type.
   2. Market Share: (Sales of Fuel Type / Total US Vehicle Sales) - Tracks the percentage of the
      market each fuel type commands annually.
   3. Year-over-Year (YoY) Growth Rate: (% Change in Sales for a Fuel Type from Prior Year) -
      Identifies which fuel types are growing or declining in popularity.
   4. Hybrid-to-EV Adoption Ratio: (HEV & PHEV Sales / BEV Sales) - Compares the adoption of hybrids
      relative to full electrics.
   5. Regional Adoption Rate: (Sales of Fuel Type in a Region / Total Sales in that Region) -
      Pinpoints geographic hotspots for different fuel types.
   6. Segment Adoption Rate: (Sales of Fuel Type in a Segment / Total Sales in that Segment) -
      Reveals which vehicle types (SUV, sedan, etc.) are leading in adoption.

Functional Requirements
Data Processing

Aggregate vehicle sales by fuel type, region, and segment

Clean and standardize attributes (fuel type, year, segment, region)

Compute metrics: adoption rates, growth rates, hybrid-to-EV ratio

Analytics

Trend analysis for hybrids vs EVs across regions and segments

Identify fast-growing segments and high-adoption regions

Forecast adoption for next 3–5 years

Visualization

Line charts for adoption trends over years

Stacked bar charts for market share per fuel type

Segment-level heatmaps showing hybrid/EV adoption

Regional choropleth maps of adoption rates

Forecast plots showing projected adoption

Deliverables

Cleaned Dataset: CSV with vehicle sales/registrations by year, fuel type, segment, and region

Jupyter Notebook: Data cleaning, analysis, and visualization

Interactive Dashboard (optional): Segment and regional adoption trends

Forecast Models: Adoption projections for hybrids and EVs

Strategic Insights Report: Recommendations for fuel-type focus, production, and marketing strategy

Value Proposition

Helps the company align production and marketing with actual consumer demand

Identifies high-potential regions and segments for hybrid and EV growth

Provides forecasted trends for strategic planning

Demonstrates data analytics, visualization, and forecasting skills using fully open datasets

Project Architecture
/data
    /raw
    /processed
/notebooks
    01_data_ingestion.ipynb
    02_data_cleaning.ipynb
    03_metric_computation.ipynb
    04_forecasting.ipynb
    05_dashboard.ipynb
/dashboard
    regional_adoption.pbix
    segment_adoption.pbix
    fuel_type_forecast.pbix
/reports
    strategic_insights.pdf
README.md


This version is specific, actionable, and framed as a solution for a business problem, while using only open, publicly available data.
