# RentGuard Rwanda: Phase II (Data Sourcing, Normalization, Logical Design)

**Student:** Ndayisenga Kevin 
**ID:** 29397  
**Course:** INSY 8311 
**Instructor:** Eric Maniraguha

## 1. Introduction
This folder contains the House Rent Prediction Dataset, downloaded from Kaggle. The dataset was created by Sourav Banerjee.

It describes residential properties advertised for rent in different cities in India, and is used in the RentGuard Rwanda project as a source of sample rental property data. It helps show what can be stored about rental properties: rent, size, location, number of bedrooms and furnishing status.

**Important:** This dataset contains information from India, not Rwanda. It does not provide actual rental information about Kigali or other cities in Rwanda.

## 2. Dataset Source
- **Dataset name:** House Rent Prediction Dataset
- **Author:** Sourav Banerjee
- **Source:** https://www.kaggle.com/datasets/iamsouravbanerjee/house-rent-prediction-dataset
- **File format:** CSV
- **Number of records:** 4,746
- **Number of columns:** 12
- **File size:** 553.7 KB

The dataset meets the course requirement of at least 500 records because it contains 4,746 records.

## 3. Folder and File Location
```text
data/
└── raw/
    └── House_Rent_Dataset.csv
```
The `raw` folder stores the original dataset exactly as downloaded from Kaggle. It must remain unchanged. Any cleaning is done during Phase IV on a separate copy.

## 4. Description of the Dataset
Each row represents one advertised residential rental property in an Indian city. The dataset has 12 columns:

 #  Column : Description 

 1. Posted On :The date when the rental property was advertised. 
 2.  BHK : The number of bedrooms, halls and kitchens. 
 3.  Rent : The advertised rental price. 
 4.   Size : The size of the property in square feet. 
 5.  Floor : The floor where the property is located and the total number of floors. 
 6.  Area Type : The type of area measurement used. 
 7.  Area Locality : The location or neighbourhood of the property. 
 8.  City : The city where the property is located. 
 9.  Furnishing Status : Whether the property is furnished, semi-furnished or unfurnished. 
 10.  Tenant Preferred : The preferred type of tenant. 
 11.  Bathroom : The number of bathrooms. 
 12.  Point of Contact : The contact category for the rental listing. 

## 5. Categories Available in the Dataset
**City (6):** Mumbai 972, Chennai 891, Bangalore 886, Hyderabad 868, Delhi 605, Kolkata 524.

**Area Type (3):** Super Area 2,446, Carpet Area 2,298, Built Area 2.

**Furnishing Status (3):** Semi-Furnished 2,251, Unfurnished 1,815, Furnished 680.

**Tenant Preferred (3):** Bachelors/Family 3,444, Bachelors 830, Family 472.

**Point of Contact (3):** Contact Owner 3,216, Contact Agent 1,529, Contact Builder 1.

## 6. Data Quality Checks
The checks covered the number of records, missing or blank values, duplicated rows, the date, rent and size columns, floor information, locality names, tenant preferences and repeated category values.

 #  Data quality check | Result |

 1.  Total records : 4,746 
 2.  Missing or blank cells : 0 
 3. Fully duplicated rows : 0 
 4. Floor rows not following "X out of Y" : 4 
 5.  Floor values written using words (Ground / Basement) : 961 
 6. Localities with leading or trailing spaces : 4 
 7. Locality names appearing in more than one city : 4 
 8.  Tenant Preferred values containing "/" (more than one preference) : 3,444 

No data was corrected during Phase II. The full report is in `data/dataset_card.md`.

## 7. Data Cleaning Planned for Phase IV

1. **Posted On:** convert the text values into DATE format.
2. **Rent:** convert to NUMBER and convert the currency from Indian Rupees (INR) to Rwandan Francs (RWF).
3. **Size:** convert to NUMBER.
4. **Floor:** separate the floor number and the total number of floors into different fields.
5. **Ground and Basement:** Ground = 0, Upper Basement = -1, Lower Basement = -2.
6. **Locality:** remove unnecessary spaces and check spelling differences.
7. **Locality identification:** include the city, because the same locality name can appear in more than one city.
8. **Tenant Preferred:** separate multiple preferences into individual rows.
9. **Categories:** create lookup tables for City, Area Type, Furnishing Status, Tenant Preferred and Point of Contact.

## 8. Dataset Limitations
- It contains rental listings from Indian cities, not Rwanda.
- It has no landlord, tenant, lease, invoice or payment records.

The landlord, tenant, lease, invoice and payment records created during Phase IV will be fictional test data and will be clearly labelled as fictional.

## 9. Licence and Data Use
The licence shown on the Kaggle dataset page is **"Other (specified in description)"**. The downloaded folder contains no separate licence file, only the CSV and `Dataset Glossary.txt`. The dataset is used for academic coursework, with credit given to the author.

Before sharing the original dataset on GitHub, the Kaggle terms must be checked to confirm whether redistribution is allowed. If it is not, the file stays on the local computer and this README explains where to download it.


## 10. Conclusion
The House Rent Prediction Dataset provides 4,746 residential rental listings from six Indian cities, with useful information about prices, sizes, locations, furnishing status and tenant preferences. It is a sample data source for RentGuard Rwanda. Because it has no Rwandan rental records or landlord, tenant, lease, invoice and payment data, fictional test data will be created in Phase IV. The original dataset is preserved in its raw form throughout the project.