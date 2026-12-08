// Oregon New Contractors - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New contractors in the Portland metro this month
const run = await client.actor('Turboextract/oregon-new-contractors').call({
    "registeredWithinDays": 30,
    "counties": [
        "Multnomah",
        "Washington",
        "Clackamas"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.endorsement, item.city);
}
