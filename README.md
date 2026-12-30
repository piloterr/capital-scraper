<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=capital-scraper"><img src="images/banner.png" alt="Capital Scraper API by Piloterr – scrape Capital data as JSON" width="100%"></a>
</p>

# Capital Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Capital Scraper API** lets you extract public data from Capital as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Capital Article API** — Get a Capital.fr article from its URL: headline, authors, dates, section, image and body paragraphs, for French business news research.
- **Capital Search API** — Search Capital.fr by keyword, or list the links of its home or section pages.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Capital Article API](#capital-article-api) | `/v2/capital/article` | 100 | Get a Capital.fr article from its URL |
| [Capital Search API](#capital-search-api) | `/v2/capital/search` | 100 | Search Capital.fr by keyword, or list the links of its home or section pages. Returns French business article titles, URLs and images. |

## Table of contents

- [How it works](#how-it-works)
- [Capital Article API](#capital-article-api)
- [Capital Search API](#capital-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Capital Article API

Get a Capital.fr article from its URL: headline, authors, dates, section, image and body paragraphs, for French business news research.

`GET | POST https://api.piloterr.com/v2/capital/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one article on capital.fr, or its path starting with a slash. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/capital/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.capital.fr/immobilier/leasing-immobilier-fonctionnement-cout-reel-et-risques-si-la-banque-dit-non-1532783",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CapitalArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.capital.fr/immobilier/leasing-immobilier-fonctionnement-cout-reel-et-risques-si-la-banque-dit-non-1532783",
});

const response = await fetch(`https://api.piloterr.com/v2/capital/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CapitalArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/capital/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.capital.fr/immobilier/leasing-immobilier-fonctionnement-cout-reel-et-risques-si-la-banque-dit-non-1532783"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.capital.fr/immobilier/leasing-immobilier-fonctionnement-cout-reel-et-risques-si-la-banque-dit-non-1532783",
  "title": "Leasing immobilier : fonctionnement, coût réel et risques si la banque dit non",
  "authors": [
    "example"
  ],
  "section": "Immobilier",
  "image_url": "https://www.capital.fr/imgre/fit/~1~cap~2026~12~18~e359d323-4fca-49a3-8edf-9494f5de5924.jpg/600x600/focusPoint/1386%2C806/leasing-immobil…",
  "paragraphs": [
    "Une période d'essai en cours, un apport insuffisant ou un crédit à la consommation non soldé peuvent compromettre un achat immobilier. Le…",
    "Trouver le logement idéal, mais ne pas pouvoir l'acheter faute de financement. C'est la mésaventure que connaissent certains ménages dont…"
  ],
  "updated_at": "2026-12-21T05:45:00+00:00",
  "description": "Une période d'essai en cours, un apport insuffisant ou un crédit à la consommation non soldé peuvent compromettre un achat immobilier. Le…",
  "published_at": "2026-12-21T05:45:00+00:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | Article URL that was read. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Names credited on the article. |
| `section` | string | Section the article is filed under. |
| `image_url` | string | Address of the main image. |
| `paragraphs` | string[] | Body text in French, one string per paragraph. |
| `updated_at` | string | Last update time, ISO 8601 with offset. |
| `description` | string | Standfirst summarising the article. |
| `published_at` | string | Publication time, ISO 8601 with offset. |

## Capital Search API

Search Capital.fr by keyword, or list the links of its home or section pages. Returns French business article titles, URLs and images.

`GET | POST https://api.piloterr.com/v2/capital/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | A keyword for the capital.fr search, or the URL of a capital.fr page. Empty lists the home page. |
| `page` | number | — | Page of 20 links for the home page or a page URL, starting at 1. No effect on a keyword search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/capital/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bourse",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CapitalSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "bourse",
});

const response = await fetch(`https://api.piloterr.com/v2/capital/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CapitalSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/capital/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bourse"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.capital.fr/entreprises-marches/essilorluxottica-historiquement-bon-marche-en-bourse-faut-il-investir-sur-laction-du-n1-de-lop…",
      "title": "EssilorLuxottica EssilorLuxottica historiquement bon marché en Bourse ? Faut-il investir sur l’action du n°1 de l’optique ?",
      "image_url": "https://www.capital.fr/imgre/fit/~1~cap~2026~12~15~56a1bbe3-ef36-4e68-821c-8ff77a1d4270.jpg/425x283/quality/63/crop-from/center/focus-poi…"
    },
    {
      "url": "https://www.capital.fr/entreprises-marches/total-du-potentiel-en-bourse-apres-un-coup-de-maitre-dans-lenergie-solaire-en-allemagne-1532682",
      "title": "TotalEnergies Total : du potentiel en Bourse après un coup de maître dans l’énergie solaire en Allemagne ?",
      "image_url": "https://www.capital.fr/imgre/fit/~1~cap~2026~12~15~7b592a38-9456-4518-b226-b4f72678d79b.jpeg/425x283/quality/63/crop-from/center/focus-po…"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 40,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Article links: title, url and image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (links returned), total_results, total_pages (both null for a keyword search) and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Capital plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Capital?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/capital/article` **100**, `/v2/capital/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper) for plans.

### What data does the Capital API return?

Each endpoint returns structured JSON: **Capital Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **Capital Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate Capital results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=capital-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=capital-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=capital-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Capital is a trademark of its respective owner. This repository is not affiliated with or endorsed by Capital. Examples are released under the MIT license.</sub>
