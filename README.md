# AGRIPREDICT

**A Weather-Based Maize Planting Decision Support System for Small-Scale Farmers in Busia County, Kenya**

## Project Team

1. **Isaac Wafula Opiyo**  
   Registration Number: C026-01-0976/2025

2. **Victor Mawira**  
   Registration Number: C026-01-0936/2025

3. **Mercy Mwenesi**  
   Registration Number: C026-01-1396/2025

4. **Lewis Brian**  
   Registration Number: C026-01-0896/2025

---

## Introduction

Agriculture is one of the main economic activities in Busia County, Kenya, with maize being among the commonly cultivated food crops.

Many small-scale farmers depend on rainfall for maize production and traditionally follow established planting seasons to determine when to prepare their farms and plant seeds.

However, changing and unpredictable rainfall patterns make it difficult for farmers to determine the most suitable time to plant maize.

## Problem Statement

Small-scale maize farmers in Busia County face difficulties determining the appropriate time to plant because rainfall does not always follow expected seasonal patterns.

Most farmers depend on traditional planting calendars, previous farming experiences, and the occurrence of initial rainfall to decide when to plant.

The main problem occurs when farmers plant maize after experiencing the first rainfall, only for the rainfall to stop for several days or weeks.

During this period, planted seeds may fail to germinate due to insufficient soil moisture, while newly emerged seedlings may dry up and die.

This situation can result in several agricultural and financial challenges:

- Loss of planted maize seeds.
- Wastage of labour and farm preparation expenses.
- Death of young maize seedlings.
- Reduced maize production.
- Additional costs associated with replanting.
- Uncertainty when deciding whether to plant or wait for more rainfall.

Another challenge is that access to reliable and understandable weather information is not always available to every small-scale farmer.

Even when forecasts are available, farmers may find it difficult to interpret the information and relate it to their planting decisions.

The existing approach of relying mainly on traditional planting seasons or the first rainfall does not adequately address the possibility of rainfall stopping shortly after planting.

Therefore, farmers need a system that can analyse weather information and help them assess the risk of planting under unfavourable conditions.

## Proposed Solution

To address this problem, AGRIPREDICT is proposed as a weather-based maize planting decision support system.

The system will analyse relevant weather parameters, particularly expected rainfall, rainfall distribution, and temperature.

Where reliable information is available, historical rainfall patterns and soil moisture information can also support the analysis.

The system will assess the risk of dry conditions during the early stages of maize development and generate appropriate planting recommendations.

For example, when weather conditions appear favourable and rainfall is expected to continue, the system may recommend considering planting.

When conditions are uncertain, it may recommend caution and continued monitoring.

When the forecast indicates a possibility of prolonged dry conditions, the system may advise farmers to delay planting.

AGRIPREDICT aims to help farmers reduce uncertainty when making planting decisions and potentially minimise losses associated with unfavourable rainfall conditions.

## Current Prototype

AGRIPREDICT currently has an initial decision-making prototype developed using SWI-Prolog.

The prototype processes weather data using rule-based logic to generate planting recommendations.

### Features

- Analyses rainfall data.
- Identifies wet and dry days.
- Calculates total rainfall.
- Determines the longest dry spell.
- Calculates average minimum and maximum temperatures.
- Generates planting recommendations.
- Provides three recommendation levels: Favourable, Caution, and Unfavourable.

### Technologies Used

- **SWI-Prolog** - Rule-based logic and decision-making.

### Recommendation Levels

**Favourable**

Weather conditions appear suitable for planting.

**Caution**

Conditions are uncertain. Farmers should continue monitoring rainfall.

**Unfavourable**

Conditions present a higher risk. Delaying planting may be advisable.

## Project Goal

The main goal of AGRIPREDICT is to use weather information and computational decision-making to help small-scale maize farmers in Busia County make informed planting decisions, reduce the risk of crop losses, and improve agricultural productivity.
