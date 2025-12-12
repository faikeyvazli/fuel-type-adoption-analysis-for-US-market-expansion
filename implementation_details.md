Data aggregation (SEPARATE INTO THOUGHT PROCESS AND READY DATASET files .md)

https://afdc.energy.gov/data/10301 https://afdc.energy.gov/data/10567
https://afdc.energy.gov/data/10304
https://www.bts.gov/content/gasoline-hybrid-and-electric-vehicle-sales
Sources: 
- https://www.kaggle.com/code/pythonafroz/a-guide-to-time-series-analysis-part-01 
(time series analysis)

REMEMBER PROPER ATTRIBUTION: https://www.fueleconomy.gov/feg/ws/ 

https://www.kaggle.com/datasets/juanmerinobermejo/us-sales-cars-dataset - this can be used for pricing
strategy


 https://www.anl.gov/sites/www/files/2023-08/Total%20Sales%20for%20Website_July%202023.pdf?ref=evinfocus.com

https://www.kaggle.com/datasets/urvishahir/electric-vehicle-specifications-dataset-2025 - 
classification by bodytype (as well as battery_capacity, range, torque)

https://www.kaggle.com/datasets/surajshivakumar/ev-adoption-usa - EV adoption (the main table used)

Read this: https://www.nrel.gov/transportation/evi-fast-registration-confirmed
**1. How have ICE, hybrid, and electric vehicle sales evolved over the past 5–10 years in the US?**
To answer this question, we need the following:
- [ ] market share analysis (the % of total sales each drivetrain represent per month or year)
- [ ] YoY ((Current Month / Same Month Last Year) - 1)
- [ ] Rolling average for smoothing

The role of a rolling average is to smooth out short-term fluctuations in data to reveal
underlying long-term trends. By calculating a series of averages of different subsets of the
data over time, it creates a clearer picture of trends in metrics like stock prices, sales
figures, or user behavior, making it easier to spot significant shifts

What data do we have?
- The sales figures for the hybrid vehicles in general throughout the US (separate figures for
HEV, PHEV, EV)
- The sales figures by states (yearly) of total vehicles, with the percentage of EVs indicated
- The separate table showing the sales of HEV and separately PHEV and BEV by models by year
(capped at 2019)

Here, I decided to use three data sources to collect the info on the HEV, PHEV, and BEV sales 
figures hev_upd, phev_sales_upd. The initial idea was to combine these datasets to understand how
the sales figures for cars with these powertrains have changed over the years.

However, the datasets have the following limitations: 
- The data post 2019 is missing.
- We don't have the total sales figures to compute the share of ICE vehicles

While working on the project, I found another, more comprehensive dataset provided by ATL.
It solved both of the problems by providing data up to and including the July of 2023,
along with total LDV sales (cars and light trucks), as well as higher granularity.

Thus, I decided to pivot and use that dataset instead.

ANL dataset and the EV adoption dataset provide the total number of vehicles sold. The former 
provides data related only to LDV (cars and light trucks), while EV adoption provides a more 
detailed info by states and includes the sales figures for trucks as well but lacks the 
division into HEV, PHEV, and BEV vehicles.
We can use each dataset to our advantage: ANL for the overall trends in the LDV market,
while EV adoption dataset for EV adoption by states, as well as the share of trucks.

Because ANL just provides a PDF version and not a ready dataset, I had to extract data
using ChatGPT.

Having two ready datasets on our hands, we can perform the EDA using SQL.

I have used the 3 year period for rolling averages, as it is kind of a "sweet spot" the let us
see the patterns. 1 year periods are not that reliable, too noisy; 5 years is too long, can miss
the important patterns [ELABORATE MORE HERE]. 

**2. Which regions show higher adoption of hybrids and EVs? What key factors, such as state 
incentives or weather patterns, correlate with higher adoption rates of EVs and hybrids?**





### NOTES
The Role of pd.to_datetime()

When you pass a DataFrame of columns (like df[['year', 'numeric_month', 'day']]) to 
pd.to_datetime(), the function has strict expectations for the column names. It looks for 
specific, standard names to identify the components it needs:

Year: Must be named 'year'

Month: Must be named 'month' (or sometimes 'mo', or 'm')

Day: Must be named 'day' (or sometimes 'd')

If the column names don't match these expected identifiers, the function cannot correctly 
assemble the date.
