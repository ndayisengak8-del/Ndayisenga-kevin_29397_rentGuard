# Data Dictionary (logical, no Oracle types yet)
PK = primary key, FK = foreign key, Req = required, Uniq = unique. Source: D = dataset, S = synthetic (fictional).

## CITY (D)
| Column | Meaning | Key | Req | Uniq |
|---|---|---|---|---|
| city_id | Identifier of the city | PK | Yes | Yes |
| city_name | Name of the city | | Yes | Yes |

## LOCALITY (D)
| locality_id | Identifier of the locality | PK | Yes | Yes |
|---|---|---|---|---|
| locality_name | Name of the neighbourhood | | Yes | Unique together with city_id |
| city_id | City it belongs to | FK to CITY | Yes | No |

## AREA_TYPE (D): area_type_id (PK), area_type_name (Req, Uniq), e.g. Super Area, Carpet Area.
## FURNISHING_STATUS (D): furnishing_id (PK), furnishing_name (Req, Uniq).
## TENANT_PREFERENCE (D): preference_id (PK), preference_name (Req, Uniq): Bachelors, Family.
## LANDLORD_TYPE (D): landlord_type_id (PK), type_name (Req, Uniq): Owner, Agent, Builder.

## LANDLORD (S)
| landlord_id | Identifier | PK | Yes | Yes |
|---|---|---|---|---|
| full_name | Fictional name | | Yes | No |
| phone | Fictional phone number | | Yes | Yes |
| landlord_type_id | Owner / Agent / Builder | FK to LANDLORD_TYPE | Yes | No |

## PROPERTY (D + S)
| property_id | Identifier of the building | PK | Yes | Yes |
|---|---|---|---|---|
| landlord_id | Who owns/manages it | FK to LANDLORD | Yes | No |
| locality_id | Where it is | FK to LOCALITY | Yes | No |
| area_type_id | How the size is measured | FK to AREA_TYPE | Yes | No |
| total_floors | Number of floors in the building | | No | No |

## UNIT (D)
| unit_id | Identifier of the rentable unit | PK | Yes | Yes |
|---|---|---|---|---|
| property_id | Building it is in | FK to PROPERTY | Yes | No |
| furnishing_id | Furnishing level | FK to FURNISHING_STATUS | Yes | No |
| floor_no | Floor number (0 = ground) | | No | No |
| bhk | Number of bedrooms | | Yes | No |
| bathrooms | Number of bathrooms | | Yes | No |
| size_sqft | Size of the unit | | Yes | No |
| monthly_rent_rwf | Asking rent per month in RWF | | Yes | No |
| posted_on | Date listing was posted | | No | No |

## UNIT_PREFERENCE (D, junction)
| unit_id | Unit | PK part 1, FK to UNIT | Yes | |
|---|---|---|---|---|
| preference_id | Preferred tenant type | PK part 2, FK to TENANT_PREFERENCE | Yes | |

## TENANT (S): tenant_id (PK), full_name (Req), phone (Req, Uniq), national_id (fictional, Uniq).
## LEASE (S)
| lease_id | Identifier | PK | Yes | Yes |
|---|---|---|---|---|
| unit_id | Unit rented | FK to UNIT | Yes | No |
| tenant_id | Tenant renting | FK to TENANT | Yes | No |
| start_date, end_date | Lease period (no overlap per unit) | | Yes | No |
| monthly_rent_rwf | Agreed rent | | Yes | No |
| status | Active / Ended | | Yes | No |

## LATE_FEE_RULE (S): rule_id (PK), grace_days (Req), fee_percent (Req), effective_from (Req).
## RENT_INVOICE (S): invoice_id (PK), lease_id (FK to LEASE, Req), rule_id (FK to LATE_FEE_RULE, optional), period_month (Req), due_date (Req), amount_due (Req), late_fee (default 0), status (Req). Unique: lease_id + period_month.
## PAYMENT (S): payment_id (PK), invoice_id (FK to RENT_INVOICE, Req), paid_on (Req), amount (Req), method (Req).
## ARREARS_ALERT (S): alert_id (PK), invoice_id (FK to RENT_INVOICE, Req), landlord_id (FK to LANDLORD, Req), created_at (Req), message (Req), is_read (Req).
## AUDIT_LOG (S): log_id (PK), table_name (Req), record_id (Req), action (Req), old_value, new_value, changed_by (Req), changed_at (Req). No FK (it is a general log).

## Relationships (crow's foot, cardinality / optionality)
- CITY 1 ──< LOCALITY: one city has one or many localities; a locality belongs to exactly one city.
- LOCALITY 1 ──< PROPERTY: a locality has zero or many properties; a property is in exactly one locality.
- LANDLORD 1 ──< PROPERTY: a landlord has one or many properties.
- PROPERTY 1 ──< UNIT: a property has one or many units.
- UNIT >──< TENANT_PREFERENCE via UNIT_PREFERENCE (many-to-many).
- UNIT 1 ──< LEASE (zero or many over time); TENANT 1 ──< LEASE.
- LEASE 1 ──< RENT_INVOICE; RENT_INVOICE 1 ──< PAYMENT (zero or many); RENT_INVOICE 1 ──< ARREARS_ALERT (zero or many).
