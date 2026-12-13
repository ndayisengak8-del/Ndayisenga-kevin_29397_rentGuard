# Normalization: UNF to 3NF (RentGuard Rwanda)

Source file: `House_Rent_Dataset.csv`, 4746 records. All rows below are the **first 5 real rows** of the unchanged CSV. The Kaggle file feeds the location, property and unit side; tenants, leases, invoices and payments are fictional and designed directly in 3NF (see `data_dictionary.md` and `erd.png`).

## UNF: the raw file (one wide row per listing)
| Posted On | BHK | Rent | Size | Floor | Area Type | Area Locality | City | Furnishing Status | Tenant Preferred | Bathroom | Point of Contact |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 2022-05-18 | 2 | 10000 | 1100 | Ground out of 2 | Super Area | Bandel | Kolkata | Unfurnished | Bachelors/Family | 2 | Contact Owner |
| 2022-05-13 | 2 | 20000 | 800 | 1 out of 3 | Super Area | Phool Bagan, Kankurgachi | Kolkata | Semi-Furnished | Bachelors/Family | 1 | Contact Owner |
| 2022-05-16 | 2 | 17000 | 1000 | 1 out of 3 | Super Area | Salt Lake City Sector 2 | Kolkata | Semi-Furnished | Bachelors/Family | 1 | Contact Owner |
| 2022-07-04 | 2 | 10000 | 800 | 1 out of 2 | Super Area | Dumdum Park | Kolkata | Unfurnished | Bachelors/Family | 1 | Contact Owner |
| 2022-05-09 | 2 | 7500 | 850 | 1 out of 2 | Carpet Area | South Dum Dum | Kolkata | Unfurnished | Bachelors | 1 | Contact Owner |

Problems: (a) `Floor` holds two values in one cell; (b) `Tenant Preferred` can hold a list (3444 of 4746 rows contain "/"); (c) the file has no listing ID.

## 1NF: every cell holds one value and every row has a key
**Dependency removed: repeating group / non-atomic values.** A `listing_id` is added, `Floor` is split into `floor_no` and `total_floors`, and the preference list becomes one row per preference.

LISTING (key: listing_id)
| listing_id | posted_on | bhk | rent_inr | size | floor_no | total_floors | area_type | locality | city | furnishing | bathroom | contact |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 2022-05-18 | 2 | 10000 | 1100 | 0 | 2 | Super Area | Bandel | Kolkata | Unfurnished | 2 | Owner |
| 2 | 2022-05-13 | 2 | 20000 | 800 | 1 | 3 | Super Area | Phool Bagan, Kankurgachi | Kolkata | Semi-Furnished | 1 | Owner |
| 3 | 2022-05-16 | 2 | 17000 | 1000 | 1 | 3 | Super Area | Salt Lake City Sector 2 | Kolkata | Semi-Furnished | 1 | Owner |
| 4 | 2022-07-04 | 2 | 10000 | 800 | 1 | 2 | Super Area | Dumdum Park | Kolkata | Unfurnished | 1 | Owner |
| 5 | 2022-05-09 | 2 | 7500 | 850 | 1 | 2 | Carpet Area | South Dum Dum | Kolkata | Unfurnished | 1 | Owner |

LISTING_PREFERENCE (key: listing_id + preference)
| listing_id | preference |
|---|---|
| 1 | Bachelors |
| 1 | Family |
| 2 | Bachelors |
| 2 | Family |
| 3 | Bachelors |
| 3 | Family |
| 4 | Bachelors |
| 4 | Family |
| 5 | Bachelors |

## 2NF: no partial dependencies
LISTING has a single-column key, and LISTING_PREFERENCE has no non-key columns, so neither has a partial dependency on a composite key. The real 2NF split separates the **building** from the **unit** inside it.
**Dependency removed: partial dependency.** `locality`, `city`, `area_type`, `total_floors` and `contact` describe the building, not the unit, so they move to PROPERTY; floor, size, rent and furnishing stay in UNIT.

PROPERTY (key: property_id)
| property_id | locality | city | area_type | total_floors | contact |
|---|---|---|---|---|---|
| 1 | Bandel | Kolkata | Super Area | 2 | Owner |
| 2 | Phool Bagan, Kankurgachi | Kolkata | Super Area | 3 | Owner |
| 3 | Salt Lake City Sector 2 | Kolkata | Super Area | 3 | Owner |
| 4 | Dumdum Park | Kolkata | Super Area | 2 | Owner |
| 5 | South Dum Dum | Kolkata | Carpet Area | 2 | Owner |

UNIT (key: unit_id)
| unit_id | property_id | floor_no | bhk | bathroom | size | furnishing | rent_inr | posted_on |
|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 2 | 2 | 1100 | Unfurnished | 10000 | 2022-05-18 |
| 2 | 2 | 1 | 2 | 1 | 800 | Semi-Furnished | 20000 | 2022-05-13 |
| 3 | 3 | 1 | 2 | 1 | 1000 | Semi-Furnished | 17000 | 2022-05-16 |
| 4 | 4 | 1 | 2 | 1 | 800 | Unfurnished | 10000 | 2022-07-04 |
| 5 | 5 | 1 | 2 | 1 | 850 | Unfurnished | 7500 | 2022-05-09 |

## 3NF: no transitive dependencies
| Split | Dependency removed (one sentence) |
|---|---|
| `city` into CITY, `locality` into LOCALITY (with city_id) | Transitive: property_id -> locality -> city, so city depends on the locality, not on the property. |
| `area_type` into AREA_TYPE | Transitive: the area-type name is a fixed descriptive value, stored once and referenced by id. |
| `furnishing` into FURNISHING_STATUS | Transitive: the furnishing name is stored once and referenced by id. |
| `contact` into LANDLORD_TYPE, linked through LANDLORD | Transitive: property_id -> landlord -> landlord_type, so the type depends on the landlord, not on the property. |
| preference into TENANT_PREFERENCE + junction UNIT_PREFERENCE | Many-to-many: a unit accepts many preferences and a preference applies to many units. |

Resulting rows (ids are assigned in sorted order over the whole file):

CITY
| city_id | city_name |
|---|---|
| 5 | Kolkata |

LOCALITY
| locality_id | locality_name | city_id |
|---|---|---|
| 1417 | Bandel | 5 |
| 1556 | Phool Bagan, Kankurgachi | 5 |
| 1587 | Salt Lake City Sector 2 | 5 |
| 1464 | Dumdum Park | 5 |
| 1606 | South Dum Dum | 5 |

AREA_TYPE
| area_type_id | area_type_name |
|---|---|
| 3 | Super Area |
| 2 | Carpet Area |

FURNISHING_STATUS
| furnishing_id | furnishing_name |
|---|---|
| 3 | Unfurnished |
| 2 | Semi-Furnished |

LANDLORD_TYPE
| landlord_type_id | type_name |
|---|---|
| 4 | Owner |

TENANT_PREFERENCE
| preference_id | preference_name |
|---|---|
| 1 | Bachelors |
| 2 | Family |

PROPERTY
| property_id | locality_id | area_type_id | total_floors | landlord_type (via landlord) |
|---|---|---|---|---|
| 1 | 1417 | 3 | 2 | 4 |
| 2 | 1556 | 3 | 3 | 4 |
| 3 | 1587 | 3 | 3 | 4 |
| 4 | 1464 | 3 | 2 | 4 |
| 5 | 1606 | 2 | 2 | 4 |

UNIT
| unit_id | property_id | furnishing_id | floor_no | bhk | bathrooms | size_sqft | monthly_rent_inr | posted_on |
|---|---|---|---|---|---|---|---|---|
| 1 | 1 | 3 | 0 | 2 | 2 | 1100 | 10000 | 2022-05-18 |
| 2 | 2 | 2 | 1 | 2 | 1 | 800 | 20000 | 2022-05-13 |
| 3 | 3 | 2 | 1 | 2 | 1 | 1000 | 17000 | 2022-05-16 |
| 4 | 4 | 3 | 1 | 2 | 1 | 800 | 10000 | 2022-07-04 |
| 5 | 5 | 3 | 1 | 2 | 1 | 850 | 7500 | 2022-05-09 |

UNIT_PREFERENCE (junction)
| unit_id | preference_id |
|---|---|
| 1 | 1 |
| 1 | 2 |
| 2 | 1 |
| 2 | 2 |
| 3 | 1 |
| 3 | 2 |
| 4 | 1 |
| 4 | 2 |
| 5 | 1 |

## Field mapping and Phase IV cleaning checklist
| Raw field | Target | Conversion needed |
|---|---|---|
| (generated) | PROPERTY.property_id, UNIT.unit_id | Generate surrogate keys |
| Posted On | UNIT.posted_on | Text to DATE |
| BHK | UNIT.bhk | Text to NUMBER |
| Rent | UNIT.monthly_rent_rwf | Text to NUMBER, then INR to RWF (state the rate and date) |
| Size | UNIT.size_sqft | Text to NUMBER |
| Floor | UNIT.floor_no and PROPERTY.total_floors | Split "X out of Y"; Ground = 0, Upper Basement = -1, Lower Basement = -2 |
| Area Type | PROPERTY.area_type_id | Look up in AREA_TYPE |
| Area Locality | PROPERTY.locality_id | Trim, standardise spelling, look up in LOCALITY |
| City | LOCALITY.city_id | Look up in CITY (Indian cities; state in Phase IV whether they are relabelled as Kigali districts) |
| Furnishing Status | UNIT.furnishing_id | Look up in FURNISHING_STATUS |
| Tenant Preferred | UNIT_PREFERENCE rows | Split "Bachelors/Family" into separate rows |
| Bathroom | UNIT.bathrooms | Text to NUMBER |
| Point of Contact | LANDLORD.landlord_type_id | Remove "Contact ", look up in LANDLORD_TYPE |

