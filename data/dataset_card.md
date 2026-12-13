# Dataset Card: House Rent Prediction Dataset

## 1. General Dataset Information
| Item | Description |
|---|---|
| Dataset | House Rent Prediction Dataset |
| Author | Sourav Banerjee (Kaggle) |
| Source | https://www.kaggle.com/datasets/iamsouravbanerjee/house-rent-prediction-dataset |
| Licence | Other (specified in description), exactly as displayed in the Licence box on the Kaggle dataset page (checked on 2026-11-30). |
| Format | CSV file (comma-separated values) with one header row. |
| File location | `data/raw/House_Rent_Dataset.csv` (the original file has not been modified). |
| Dataset size | 4,746 records, 12 columns and 553.7 KB. |
| Date collected | 2026-11-30 (date downloaded from Kaggle). |
| Meaning of one record | Each record represents one advertised residential rental property listing in an Indian city. It does not represent a tenant, lease, invoice or payment. |
| Personal data | No personal information was found, such as names, phone numbers or identification numbers. The Point of Contact column contains only contact categories. |
| Course requirement | At least 500 records are required. This dataset satisfies the requirement with 4,746 records. |

**Licence explanation:** The downloaded folder does not contain a separate licence file. It contains only the CSV file and `Dataset Glossary.txt`. The dataset is used for academic coursework, with credit given to the author.

## 2. Dataset Columns
The dataset contains 12 columns:
1. **Posted On**: the date when the rental listing was posted.
2. **BHK**: the number of bedrooms, halls and kitchens.
3. **Rent**: the advertised rental price.
4. **Size**: the size of the property in square feet.
5. **Floor**: the floor where the property is located and the total number of floors.
6. **Area Type**: the type of area measurement used.
7. **Area Locality**: the location or neighbourhood of the property.
8. **City**: the city where the property is located.
9. **Furnishing Status**: whether the property is furnished, semi-furnished or unfurnished.
10. **Tenant Preferred**: the preferred type of tenant.
11. **Bathroom**: the number of bathrooms.
12. **Point of Contact**: the contact category for the rental listing.

## 3. Data Quality Report
**Important:** No data was corrected or modified during Phase II. The table only reports the problems identified and explains what should be done during Phase IV.

| # | Data quality check | Result | What to do in Phase IV |
|---|---|---|---|
| 1 | Total number of records | 4,746 | Confirms the dataset size. |
| 2 | Missing or blank cells in all columns | 0 | No missing values were found. |
| 3 | Completely duplicated rows | 0 | Decide during Phase IV whether duplicate removal is necessary. |
| 4 | `Posted On` stored as text and unable to be parsed as a date | 0 | Convert the text into DATE format. |
| 5 | `Rent` stored as text: non-numeric values / zero or negative values | 0 / 0 | Convert into NUMBER format, then convert INR to RWF. Range: 1,200 to 3,500,000. |
| 6 | `Size` stored as text: non-numeric values / zero or negative values | 0 / 0 | Convert into NUMBER format. Range: 10 to 8,000 square feet. |
| 7 | `Floor` values not following the format "X out of Y" | 4 | Separate into floor_no and total_floors. If the total floors are not provided, use NULL. |
| 8 | `Floor` values written using words instead of numbers (Ground / Basement) | 961 | Convert Ground = 0, Upper Basement = -1 and Lower Basement = -2. |
| 9 | Distinct locality names before and after lowercase conversion and trimming | 2,235 vs. 2,230 | Check and correct spelling differences. |
| 10 | Locality names containing spaces at the beginning or end | 4 rows | Remove unnecessary spaces using trimming. |
| 11 | Locality names appearing in more than one city | 4 | Include the city when identifying a locality to avoid confusion. |
| 12 | `Tenant Preferred` values containing multiple preferences separated by "/" | 3,444 | Separate each preference into its own row. |
| 13 | Distinct values for City / Area Type / Furnishing / Preference / Contact | 6 / 3 / 3 / 3 / 3 | Create lookup tables for these categories. |

## 4. Category Values Found in the Dataset
**A. City**
| City | Records |
|---|---|
| Mumbai | 972 |
| Chennai | 891 |
| Bangalore | 886 |
| Hyderabad | 868 |
| Delhi | 605 |
| Kolkata | 524 |
| **Total** | **4,746** |

**B. Area Type**
| Area Type | Records |
|---|---|
| Super Area | 2,446 |
| Carpet Area | 2,298 |
| Built Area | 2 |
| **Total** | **4,746** |

**C. Furnishing Status**
| Furnishing Status | Records |
|---|---|
| Semi-Furnished | 2,251 |
| Unfurnished | 1,815 |
| Furnished | 680 |
| **Total** | **4,746** |

**D. Tenant Preferred**
| Preference | Records |
|---|---|
| Bachelors/Family | 3,444 |
| Bachelors | 830 |
| Family | 472 |
| **Total** | **4,746** |

**E. Point of Contact**
| Contact Category | Records |
|---|---|
| Contact Owner | 3,216 |
| Contact Agent | 1,529 |
| Contact Builder | 1 |
| **Total** | **4,746** |

## 5. Dataset Limitations
1. **Different country:** the dataset contains rental listings from Indian cities, not Rwanda.
2. **No landlord information:** it does not provide actual landlord details.
3. **No tenant information:** it does not contain tenant records.
4. **No lease information:** it does not contain rental agreements or lease records.
5. **No payment information:** it does not contain rent invoices or payment records.

Therefore, the dataset cannot directly provide all the information required by RentGuard Rwanda. The landlord, tenant, lease, invoice and payment records created during Phase IV will be fictional test data and will be clearly labelled as such.

## 6. Data Preservation
The original CSV file must remain unchanged in `data/raw/House_Rent_Dataset.csv`. All cleaning and modifications are performed on a separate copy during Phase IV.
