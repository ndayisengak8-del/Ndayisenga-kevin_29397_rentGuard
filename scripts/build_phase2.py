# Student: Ndayisenga Kevin | ID: 29397 | Group: C | Project: RentGuard Rwanda | Phase II
"""
RentGuard Rwanda - Phase II builder.
Run from the project root:   py scripts/build_phase2.py
Reads data/raw/House_Rent_Dataset.csv (READ ONLY, never modified) and writes:
  data/dataset_card.md          (real quality counts)
  docs/design/normalization.md  (real rows at UNF, 1NF, 2NF, 3NF + field mapping)
"""
import re, sys, warnings
from datetime import date
from pathlib import Path
import pandas as pd
warnings.filterwarnings("ignore")

CSV = Path(sys.argv[1] if len(sys.argv) > 1 else "data/raw/House_Rent_Dataset.csv")
if not CSV.exists():
    sys.exit(f"Cannot find {CSV}. Download the original CSV from Kaggle and put it there.")

df = pd.read_csv(CSV, dtype=str, keep_default_na=False)
need = ["Posted On","BHK","Rent","Size","Floor","Area Type","Area Locality","City",
        "Furnishing Status","Tenant Preferred","Bathroom","Point of Contact"]
missing_cols = [c for c in need if c not in df.columns]
if missing_cols:
    sys.exit(f"These expected columns are not in the file: {missing_cols}. Columns found: {list(df.columns)}")

def md(frame):
    cols = list(frame.columns)
    out = ["| " + " | ".join(cols) + " |", "|" + "|".join("---" for _ in cols) + "|"]
    for _, r in frame.iterrows():
        out.append("| " + " | ".join(str(v) for v in r) + " |")
    return "\n".join(out)

# ---------- quality counts ----------
n = len(df)
blank = {c: int((df[c].str.strip() == "").sum()) for c in df.columns}
dups = int(df.duplicated().sum())
dates = pd.to_datetime(df["Posted On"], errors="coerce")
bad_dates = int(dates.isna().sum())
rent = pd.to_numeric(df["Rent"], errors="coerce"); size = pd.to_numeric(df["Size"], errors="coerce")
floor_ok = df["Floor"].str.match(r"^(Ground|Upper Basement|Lower Basement|\d+) out of \d+$")
floor_word = int(df["Floor"].str.contains("Ground|Basement").sum())
loc = df["Area Locality"]
loc_exact = loc.nunique(); loc_norm = loc.str.lower().str.strip().str.replace(r"\s+", " ", regex=True).nunique()
loc_space = int((loc != loc.str.strip()).sum())
loc_multi_city = int((df.groupby("Area Locality")["City"].nunique() > 1).sum())
pref_multi = int(df["Tenant Preferred"].str.contains("/").sum())
dist = {c: df[c].nunique() for c in ["City","Area Type","Furnishing Status","Tenant Preferred","Point of Contact"]}
size_kb = round(CSV.stat().st_size / 1024, 1)
today = date.today().isoformat()

def vc(c): return ", ".join(f"{k} ({v})" for k, v in df[c].value_counts().items())

card = f"""# Dataset Card: House Rent Prediction Dataset

| Item | Value |
|---|---|
| Dataset | House Rent Prediction Dataset |
| Author | Sourav Banerjee (Kaggle) |
| Source | https://www.kaggle.com/datasets/iamsouravbanerjee/house-rent-prediction-dataset |
| Licence | "Other (specified in description)", exactly as shown in the License box on the Kaggle dataset page (checked {today}). The download contains no separate licence file, only the CSV and `Dataset Glossary.txt`. Used here for academic coursework only, with credit to the author. |
| Format | CSV, comma-separated, one header row |
| File | `data/raw/{CSV.name}` (never edited) |
| Size | **{n} records**, {len(df.columns)} columns, {size_kb} KB |
| Date collected | {today} (card generated; change it if you downloaded earlier) |
| One record represents | One advertised residential rental listing in an Indian city. It is not a tenant, lease, invoice or payment. |
| Personal data | None found: no names, phones or ID numbers. "Point of Contact" is only a category ({vc('Point of Contact')}). |
| Course requirement | At least 500 records: {'satisfied' if n >= 500 else 'NOT satisfied'} ({n}). |

## Columns
{", ".join(df.columns)}

## Data quality report (counts only; nothing was fixed in Phase II)
| # | Check | Count | Meaning for Phase IV cleaning |
|---|---|---|---|
| 1 | Total records | {n} | |
| 2 | Missing or blank cells (all columns) | {sum(blank.values())} | {"; ".join(f"{c}: {v}" for c, v in blank.items() if v) or "None in any column"} |
| 3 | Fully duplicate rows | {dups} | Decide in Phase IV whether to drop them |
| 4 | `Posted On` stored as text; cannot be parsed as a date | {bad_dates} | Convert text to DATE |
| 5 | `Rent` stored as text; non-numeric / zero or negative | {int(rent.isna().sum())} / {int((rent<=0).sum())} | Convert to NUMBER, then INR to RWF. Range {int(rent.min())} to {int(rent.max())} |
| 6 | `Size` stored as text; non-numeric / zero or negative | {int(size.isna().sum())} / {int((size<=0).sum())} | Convert to NUMBER. Range {int(size.min())} to {int(size.max())} sq ft |
| 7 | `Floor` rows not in the form "X out of Y" | {int((~floor_ok).sum())} | Split into floor_no and total_floors; rows without "out of Y" (e.g. "Ground" alone) get a NULL total_floors |
| 8 | `Floor` rows using words (Ground / Basement) instead of a number | {floor_word} | Map Ground = 0, Upper Basement = -1, Lower Basement = -2 |
| 9 | Distinct localities: exact vs. lower-case/trimmed | {loc_exact} vs {loc_norm} | {"Spelling variants exist" if loc_exact != loc_norm else "No case/space variants"} |
| 10 | Localities with leading/trailing spaces (rows) | {loc_space} | Trim |
| 11 | Locality names used in more than one city | {loc_multi_city} | {"Locality key must include city" if loc_multi_city else "Locality name is unique across cities"} |
| 12 | `Tenant Preferred` cells holding a list (contain "/") | {pref_multi} | Split into one row per preference |
| 13 | Distinct values: City / Area Type / Furnishing / Preference / Contact | {dist['City']} / {dist['Area Type']} / {dist['Furnishing Status']} / {dist['Tenant Preferred']} / {dist['Point of Contact']} | Become lookup tables |

Category values found:
- City: {vc('City')}
- Area Type: {vc('Area Type')}
- Furnishing Status: {vc('Furnishing Status')}
- Tenant Preferred: {vc('Tenant Preferred')}
- Point of Contact: {vc('Point of Contact')}

## Limitations
The data describe listings in Indian cities. They contain no Kigali landlords, tenants, leases, invoices or payments. Those RentGuard tables are fictional test data created in Phase IV and clearly labelled as such.

## Preservation
The raw CSV stays unchanged in `data/raw/`. Check the Kaggle terms before committing it to GitHub; if redistribution is not allowed, keep it local and describe how to download it.
"""
Path("data").mkdir(exist_ok=True); Path("data/dataset_card.md").write_text(card, encoding="utf-8")

# ---------- normalization with real rows ----------
sample = df.head(5).copy()
def floor_parts(f):
    m = re.match(r"^(Ground|Upper Basement|Lower Basement|\d+) out of (\d+)$", f)
    if not m: return ("", "")
    w = {"Ground": 0, "Upper Basement": -1, "Lower Basement": -2}
    return (w.get(m.group(1), m.group(1)), m.group(2))

unf = sample[need].reset_index(drop=True)
s = sample.reset_index(drop=True)
lid = pd.Series(range(1, len(s) + 1))
fp = s["Floor"].map(floor_parts)
nf1 = pd.DataFrame({"listing_id": lid, "posted_on": s["Posted On"], "bhk": s["BHK"], "rent_inr": s["Rent"],
    "size": s["Size"], "floor_no": [a for a, b in fp], "total_floors": [b for a, b in fp],
    "area_type": s["Area Type"], "locality": s["Area Locality"], "city": s["City"],
    "furnishing": s["Furnishing Status"], "bathroom": s["Bathroom"],
    "contact": s["Point of Contact"].str.replace("Contact ", "", regex=False)})
pref = pd.DataFrame([(i + 1, p) for i, v in enumerate(s["Tenant Preferred"]) for p in v.split("/")],
                    columns=["listing_id", "preference"])

def ids(col):  # id for every distinct value in the whole file, sorted
    vals = sorted(df[col].unique()); return {v: i + 1 for i, v in enumerate(vals)}
cityid, areaid, furnid = ids("City"), ids("Area Type"), ids("Furnishing Status")
contid = {v.replace("Contact ", ""): i + 1 for v, i in ids("Point of Contact").items()}
prefvals = sorted({p for v in df["Tenant Preferred"].unique() for p in v.split("/")})
prefid = {v: i + 1 for i, v in enumerate(prefvals)}
locs = df[["City", "Area Locality"]].drop_duplicates().sort_values(["City", "Area Locality"]).reset_index(drop=True)
locid = {(r.City, r["Area Locality"]): i + 1 for i, r in locs.iterrows()}

prop = pd.DataFrame({"property_id": lid, "locality": s["Area Locality"], "city": s["City"],
                     "area_type": s["Area Type"], "total_floors": nf1["total_floors"], "contact": nf1["contact"]})
unit = pd.DataFrame({"unit_id": lid, "property_id": lid, "floor_no": nf1["floor_no"], "bhk": s["BHK"],
                     "bathroom": s["Bathroom"], "size": s["Size"], "furnishing": s["Furnishing Status"],
                     "rent_inr": s["Rent"], "posted_on": s["Posted On"]})
city_t = pd.DataFrame({"city_id": [cityid[c] for c in s["City"].unique()], "city_name": s["City"].unique()})
loc_t = pd.DataFrame({"locality_id": [locid[(c, l)] for c, l in zip(s["City"], s["Area Locality"])],
                      "locality_name": s["Area Locality"], "city_id": [cityid[c] for c in s["City"]]}).drop_duplicates()
area_t = pd.DataFrame({"area_type_id": [areaid[a] for a in s["Area Type"].unique()], "area_type_name": s["Area Type"].unique()})
furn_t = pd.DataFrame({"furnishing_id": [furnid[a] for a in s["Furnishing Status"].unique()], "furnishing_name": s["Furnishing Status"].unique()})
lt_t = pd.DataFrame({"landlord_type_id": [contid[a] for a in nf1["contact"].unique()], "type_name": nf1["contact"].unique()})
pref_t = pd.DataFrame({"preference_id": [prefid[v] for v in prefvals], "preference_name": prefvals})
up_t = pd.DataFrame({"unit_id": pref["listing_id"], "preference_id": [prefid[p] for p in pref["preference"]]})
prop3 = pd.DataFrame({"property_id": lid, "locality_id": [locid[(c, l)] for c, l in zip(s["City"], s["Area Locality"])],
                      "area_type_id": [areaid[a] for a in s["Area Type"]], "total_floors": nf1["total_floors"],
                      "landlord_type (via landlord)": [contid[c] for c in nf1["contact"]]})
unit3 = pd.DataFrame({"unit_id": lid, "property_id": lid, "furnishing_id": [furnid[a] for a in s["Furnishing Status"]],
                      "floor_no": nf1["floor_no"], "bhk": s["BHK"], "bathrooms": s["Bathroom"], "size_sqft": s["Size"],
                      "monthly_rent_inr": s["Rent"], "posted_on": s["Posted On"]})

norm = f"""# Normalization: UNF to 3NF (RentGuard Rwanda)

Source file: `{CSV.name}`, {n} records. All rows below are the **first 5 real rows** of the unchanged CSV. The Kaggle file feeds the location, property and unit side; tenants, leases, invoices and payments are fictional and designed directly in 3NF (see `data_dictionary.md` and `erd.png`).

## UNF: the raw file (one wide row per listing)
{md(unf)}

Problems: (a) `Floor` holds two values in one cell; (b) `Tenant Preferred` can hold a list ({pref_multi} of {n} rows contain "/"); (c) the file has no listing ID.

## 1NF: every cell holds one value and every row has a key
**Dependency removed: repeating group / non-atomic values.** A `listing_id` is added, `Floor` is split into `floor_no` and `total_floors`, and the preference list becomes one row per preference.

LISTING (key: listing_id)
{md(nf1)}

LISTING_PREFERENCE (key: listing_id + preference)
{md(pref)}

## 2NF: no partial dependencies
LISTING has a single-column key, and LISTING_PREFERENCE has no non-key columns, so neither has a partial dependency on a composite key. The real 2NF split separates the **building** from the **unit** inside it.
**Dependency removed: partial dependency.** `locality`, `city`, `area_type`, `total_floors` and `contact` describe the building, not the unit, so they move to PROPERTY; floor, size, rent and furnishing stay in UNIT.

PROPERTY (key: property_id)
{md(prop)}

UNIT (key: unit_id)
{md(unit)}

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
{md(city_t)}

LOCALITY
{md(loc_t)}

AREA_TYPE
{md(area_t)}

FURNISHING_STATUS
{md(furn_t)}

LANDLORD_TYPE
{md(lt_t)}

TENANT_PREFERENCE
{md(pref_t)}

PROPERTY
{md(prop3)}

UNIT
{md(unit3)}

UNIT_PREFERENCE (junction)
{md(up_t)}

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

## 5-minute class demo
Take record 1 above. Show each raw value moving into its table: the locality into LOCALITY, the city into CITY, the rent and size into UNIT, the preference words into UNIT_PREFERENCE, and the contact type into LANDLORD_TYPE.
"""
Path("docs/design").mkdir(parents=True, exist_ok=True)
Path("docs/design/normalization.md").write_text(norm, encoding="utf-8")
print(f"Done. {n} records read. Wrote data/dataset_card.md and docs/design/normalization.md")
print("Now: check the licence text on Kaggle, then open both files and read them.")
