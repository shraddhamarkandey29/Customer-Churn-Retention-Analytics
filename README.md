# Telco Customer Churn & Retention Analytics Dashboard

An interactive, executive-level **Power BI** dashboard designed to identify key drivers of customer churn, quantify monthly revenue at risk, and uncover actionable retention strategies.

![Telco Customer Churn & Retention Dashboard](dashboard/churn_dashboard.png)

## Project Overview
Customer attrition directly impacts recurring revenue in subscription-based telecom businesses. This project transforms raw customer telemetry and billing records into a clear visual story—highlighting high-risk segments through intentional color coding (**Coral Red** for high-churn risk indicators, **Slate Gray** for neutral benchmarks, and **Dark Navy** for executive KPIs).

## Key Metrics (KPIs)
* **Total Customers:** `7K`
* **Churned Customers:** `2K`
* **Overall Churn Rate:** `26.54%`
* **Lost Monthly Revenue:** `$139.13K`

## Key Insights from the Dashboard
1. **Contract Type is the #1 Churn Driver:** Customers on **Month-to-month** contracts churn at **42.71%**, compared to just **11.27%** for **One year** and **2.83%** for **Two year** contracts.
2. **Fiber Optic Service Friction:** **Fiber optic** users show a significantly higher churn rate (**41.89%**) than **DSL** (**18.96%**) or customers without internet (**7.40%**), signaling potential pricing or service-quality dissatisfaction.
3. **Lack of Tech Support Increases Risk:** Customers **without Tech Support** churn at **41.64%**, nearly **3x higher** than those with active support (**15.17%**).
4. **Payment Method Correlation:** **Electronic check** users have the highest churn rate at **45.29%**, whereas automatic payment methods (Bank Transfer & Credit Card) stay below **17%**.

## Actionable Recommendations
* **Incentivize Long-Term Contracts:** Offer targeted discounts or loyalty perks to migrate Month-to-month users to 1-year or 2-year plans.
* **Bundle Tech Support:** Include free or discounted Tech Support trials for high-value Fiber Optic subscribers to reduce early dissatisfaction.
* **Promote Auto-Pay:** Introduce small billing incentives to shift customers away from manual Electronic Checks toward automated Bank Transfers or Credit Cards.

## Tools & Features Used
* **Power BI Desktop:** Data modeling, custom measures, and interactive reporting
* **UI/UX Design:** Modern SaaS-style layout featuring rounded corners (`8 px`), subtle drop shadows, balanced canvas contrast, and **Tile-style interactive slicers** (`Partner`, `Gender`, `SeniorCitizen`)

## Repository Structure
```text
├── Telco_Churn_Dashboard.pbix   # Interactive Power BI dashboard file
├── churn_dashboard.png          # High-resolution dashboard preview
└── README.md                    # Project documentation & business insights
