"""Oregon New Contractors - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New residential general contractors from the last 14 days
run = client.actor("Turboextract/oregon-new-contractors").call(run_input={
    "registeredWithinDays": 14,
    "endorsements": [
        "residential general"
    ],
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("businessName"), item.get("endorsement"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
