<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Peerlist Scraper API by Piloterr – scrape Peerlist data as JSON" width="100%"></a>
</p>

# Peerlist Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Peerlist Scraper API** lets you extract public data from Peerlist as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Peerlist Launch API** — Fetch one Peerlist project from its URL, handle/project/slug, or a slug listed in the current Launchpad week.
- **Peerlist Search API** — List Peerlist Launchpad projects from a week URL, a category URL, or a keyword that filters the current week.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Peerlist Launch API](#peerlist-launch-api) | `/v2/peerlist/launch` | 100 | Fetch one Peerlist project from its URL, handle/project/slug, or a slug listed in the current Launchpad week. |
| [Peerlist Search API](#peerlist-search-api) | `/v2/peerlist/search` | 100 | List Peerlist Launchpad projects from a week URL, a category URL, or a keyword that filters the current week. |

## Table of contents

- [How it works](#how-it-works)
- [Peerlist Launch API](#peerlist-launch-api)
- [Peerlist Search API](#peerlist-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Peerlist Launch API

Fetch one Peerlist project from its URL, handle/project/slug, or a slug listed in the current Launchpad week.

`GET | POST https://api.piloterr.com/v2/peerlist/launch` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Peerlist project URL, handle/project/slug, or a project slug from the current Launchpad week. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/peerlist/launch",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://peerlist.io/pvkarty/project/ext-watch",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PeerlistLaunch = {
  id?: string;
  logo?: string;
  rank?: number;
  slug?: string;
  tags?: string[];
  title?: string;
  images?: string[];
  rating?: number;
  tagline?: string;
  website?: string;
  hackathon?: unknown;
  categories?: string[];
  created_at?: string;
  description?: string;
  featured_on?: string;
  launch_week?: number;
  launch_year?: number;
  project_url?: string;
  rank_weekly?: number;
  creator_name?: string;
  launch_month?: string;
  rating_count?: number;
  comment_count?: number;
  upvotes_count?: number;
  bookmark_count?: number;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://peerlist.io/pvkarty/project/ext-watch",
});

const response = await fetch(`https://api.piloterr.com/v2/peerlist/launch?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PeerlistLaunch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/peerlist/launch
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://peerlist.io/pvkarty/project/ext-watch"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "PRJH9OBQ7DMG8LQ88H8988J9MBLMQE",
  "logo": "https://dqy38fnwh4fqs.cloudfront.net/UHMQ6OO6KMKN66E2Q99GDARAMJB8/projects/ext-watchf2cb1c50-b557-4d83-9d89-61ee8061230d",
  "rank": 1,
  "slug": "ext-watch",
  "tags": [
    "NextJS",
    "supabase"
  ],
  "title": "Ext Watch",
  "images": [
    "https://dqy38fnwh4fqs.cloudfront.net/UHMQ6OO6KMKN66E2Q99GDARAMJB8/projects/ext-watch63c2036f-d5b3-406f-8c73-8e7840e8f26e",
    "https://dqy38fnwh4fqs.cloudfront.net/UHMQ6OO6KMKN66E2Q99GDARAMJB8/projects/ext-watchb18f18ff-5b3f-4085-b7c0-a95522c4ce60"
  ],
  "rating": 5,
  "tagline": "Chrome Web Store analytics: find ideas, make money",
  "website": "https://extwatch.com",
  "hackathon": null,
  "categories": [
    "Analytics Tool",
    "SaaS"
  ],
  "created_at": "2026-10-06T03:33:34.761Z",
  "description": "🚀 New: Launch Calendar — every new Chrome extension, day by day. 500+ launch every single day , and you can spot which ones come from mak…",
  "featured_on": "2026-10-12T00:30:00.704Z",
  "launch_week": 42,
  "launch_year": 2026,
  "project_url": "https://peerlist.io/pvkarty/project/ext-watch",
  "rank_weekly": 1,
  "creator_name": "Karthikeyan PV",
  "launch_month": "Oct",
  "rating_count": 4,
  "comment_count": 21,
  "upvotes_count": 163,
  "bookmark_count": 7
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `logo` | string |  |
| `rank` | integer |  |
| `slug` | string |  |
| `tags` | string[] |  |
| `title` | string |  |
| `images` | string[] |  |
| `rating` | integer |  |
| `tagline` | string |  |
| `website` | string |  |
| `hackathon` | null |  |
| `categories` | string[] |  |
| `created_at` | string |  |
| `description` | string |  |
| `featured_on` | string |  |
| `launch_week` | integer |  |
| `launch_year` | integer |  |
| `project_url` | string |  |
| `rank_weekly` | integer |  |
| `creator_name` | string |  |
| `launch_month` | string |  |
| `rating_count` | integer |  |
| `comment_count` | integer |  |
| `upvotes_count` | integer |  |
| `bookmark_count` | integer |  |

## Peerlist Search API

List Peerlist Launchpad projects from a week URL, a category URL, or a keyword that filters the current week.

`GET | POST https://api.piloterr.com/v2/peerlist/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a Peerlist Launchpad URL. A keyword filters the current week. Put page on the URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/peerlist/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://peerlist.io/launchpad/2026/week/42",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PeerlistSearch = {
  results?: {
    id?: string;
    logo?: string;
    rank?: number;
    slug?: string;
    title?: string;
    rating?: number;
    tagline?: string;
    categories?: string[];
    featured_on?: string;
    project_url?: string;
    rank_weekly?: number;
    creator_name?: string;
    rating_count?: number;
    comment_count?: number;
    upvotes_count?: number;
    bookmark_count?: number;
    creator_handle?: string;
    is_weekly_winner?: boolean;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://peerlist.io/launchpad/2026/week/42",
});

const response = await fetch(`https://api.piloterr.com/v2/peerlist/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PeerlistSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/peerlist/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://peerlist.io/launchpad/2026/week/42"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "PRJH9OBQ7DMG8LQ88H8988J9MBLMQE",
      "logo": "https://dqy38fnwh4fqs.cloudfront.net/UHMQ6OO6KMKN66E2Q99GDARAMJB8/projects/ext-watchf2cb1c50-b557-4d83-9d89-61ee8061230d?v1.1",
      "rank": 1,
      "slug": "ext-watch",
      "title": "Ext Watch",
      "rating": 5,
      "tagline": "Chrome Web Store analytics: find ideas, make money",
      "categories": [
        "Analytics Tool",
        "SaaS"
      ],
      "featured_on": "2026-10-12T00:30:00.704Z",
      "project_url": "https://peerlist.io/pvkarty/project/ext-watch",
      "rank_weekly": 1,
      "creator_name": "Karthikeyan PV",
      "rating_count": 4,
      "comment_count": 21,
      "upvotes_count": 163,
      "bookmark_count": 7,
      "creator_handle": "pvkarty",
      "is_weekly_winner": true
    }
  ],
  "pagination": {
    "next": "https://peerlist.io/launchpad/2026/week/42?page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 13,
    "total_results": 298
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].logo` | string |  |
| `results[].rank` | integer |  |
| `results[].slug` | string |  |
| `results[].title` | string |  |
| `results[].rating` | integer |  |
| `results[].tagline` | string |  |
| `results[].categories` | string[] |  |
| `results[].featured_on` | string |  |
| `results[].project_url` | string |  |
| `results[].rank_weekly` | integer |  |
| `results[].creator_name` | string |  |
| `results[].rating_count` | integer |  |
| `results[].comment_count` | integer |  |
| `results[].upvotes_count` | integer |  |
| `results[].bookmark_count` | integer |  |
| `results[].creator_handle` | string |  |
| `results[].is_weekly_winner` | boolean |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Launch | Search |
|---|---|---|
| cURL (Bash) | [`launch`](examples/curl/launch.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`launch`](examples/php/launch.php) | [`search`](examples/php/search.php) |
| C# | [`launch`](examples/csharp/Launch.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`launch`](examples/go/launch.go) | [`search`](examples/go/search.go) |
| Java | [`launch`](examples/java/LaunchExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`launch`](examples/ruby/launch.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`launch`](examples/nodejs/launch.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Peerlist plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Peerlist?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/peerlist/launch` **100**, `/v2/peerlist/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Peerlist API return?

Each endpoint returns structured JSON: **Peerlist Launch** — `id`, `logo`, `rank`, `slug`, `tags`, `title`; **Peerlist Search** — `results[]`, `results[].id`, `results[].logo`, `results[].rank`, `results[].slug`, `results[].title`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Indie Hackers Scraper API](https://github.com/piloterr/indiehackers-scraper)
- [Launching Next Scraper API](https://github.com/piloterr/launchingnext-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Peerlist is a trademark of its respective owner. This repository is not affiliated with or endorsed by Peerlist. Examples are released under the MIT license.</sub>
