# Oregon New Contractors: CCB License Leads with Phone, Bond and Insurance

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/oregon-new-contractors)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20contractor-brightgreen)](#pricing)

**Export newly licensed Oregon contractors from the Construction Contractors Board with business name, license number, license type, endorsement, registration date, expiry, phone, address, county, responsible managing individual, bond company and amount, and insurance company, amount and expiry.** Filter by date, endorsement, county, city, ZIP or keyword. No API key.

Oregon licensed 341 new contractors in the last 30 days, and every license lists a phone number. 212 are residential general contractors. Portland had 32, Bend and Salem 15 each, and 47 are based out of state. 299 name their liability insurer, and Next Insurance alone covers 43.

**Try it now →** [apify.com/Turboextract/oregon-new-contractors](https://apify.com/Turboextract/oregon-new-contractors)

---

## Why this exists

- The CCB publishes every active license in one file with dates stored as text.
- New licenses have to be picked out by original registration date.
- Bond and insurance details sit in separate columns that are hard to scan.
- Insurers, suppliers and software companies want new contractors with phone numbers in one sheet.

---

## Who this is for

- **Insurance agents and bond producers**: see the carrier, amount and expiry for each new contractor
- **Building supply dealers** opening trade accounts
- **Contractor software**: estimating, scheduling, invoicing and CRM
- **Accountants and payroll firms** serving new trade businesses
- **Marketing agencies** selling websites and lead generation to contractors

---

## What you get

```json
{
  "businessName": "Metal Mushroom LLC",
  "licenseNumber": "264735",
  "licenseType": "RGC",
  "endorsement": "Residential General Contractor",
  "registeredOn": "2026-12-05",
  "licenseExpires": "2028-12-05",
  "city": "Mount Hood/Parkdale",
  "county": "Hood River",
  "state": "OR",
  "zip": "97041",
  "bondCompany": "Rli Insurance Company",
  "bondAmount": 25000,
  "insuranceCompany": "Next Insurance Us Company",
  "insuranceAmount": 1000000,
  "insuranceExpires": "2027-10-26"
}
```

The sample is shortened. Every row also has the phone number, street address, responsible managing individual, exempt status and bond and insurance expiry dates.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[CCB active licenses on data.oregon.gov] --> C[Newest registrations first] --> D[Clean rows with phone]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Registered within days**, like 14.
3. Add **Endorsements**, like `residential general`, or **Counties**, like `Multnomah`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~oregon-new-contractors/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"registeredWithinDays": 14, "endorsements": ["residential general"], "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/oregon-new-contractors").call(run_input={"registeredWithinDays": 30, "counties": ["Multnomah", "Washington", "Clackamas"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["endorsement"], row["phone"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `registeredWithinDays` | 14 | Licenses first registered in the last N days |
| `endorsements` | – | Words in the endorsement, like residential general or commercial |
| `counties` | – | County names, or Out of State |
| `cities` | – | City names |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the business name |
| `includeLeadPaintOnly` | true | Keep separate lead based paint licenses |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per contractor delivered.** 1,000 contractors cost $2.

| Option | 1,000 contractors |
|---|---|
| **Oregon New Contractors** | **$2** |
| Paid contractor lead lists | $100s per month |
| Looking up contractors on the CCB site one by one | hours every week |

---

## Common use cases

- **Insurance and bond renewals**: the carrier and expiry date are on every row
- **Supplier prospecting** by endorsement and county
- **SaaS outreach** to new contractors that still need software
- **Territory planning** with counts by city and county
- **Datasets**: new contractor formation for research or AI

---

## Tips for best results

- Schedule a weekly run with **Registered within days** at 7.
- Use **Endorsements** `commercial` for larger firms.
- Turn off **Include lead paint licenses** to keep only new general and specialty contractors.

---

## Pairs well with

- [Washington New Contractors](https://apify.com/Turboextract/washington-new-contractors): newly licensed Washington contractors with phone
- [Building Permit Leads](https://apify.com/Turboextract/building-permit-leads): new building permits in US cities
- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new LLCs in Oregon and four other states

---

## FAQ

**Do I need a key?** No. The actor reads the CCB active license file on the Oregon open data portal.

**How fresh is the data?** The CCB updates the file daily.

**What counts as new?** A license whose original registration date falls in your window.

**Why do some contractors appear twice?** A lead based paint license is a separate license linked to the main one. Related license shows the link.

**Is the phone number always included?** Yes. The CCB publishes a phone number for every active license.

---

## SEO keywords

Oregon new contractors, Oregon CCB license list, new contractor leads Oregon, CCB license data export, new roofing companies Portland, contractor insurance leads Oregon, Oregon contractor phone list, new construction companies Oregon

---

## Support

- Actor page: https://apify.com/Turboextract/oregon-new-contractors
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
