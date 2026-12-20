# Evita Amenzi API: Romanian vehicle data by plate number

[![CI](https://github.com/gondas33/evita-amenzi-api/actions/workflows/ci.yml/badge.svg)](https://github.com/gondas33/evita-amenzi-api/actions/workflows/ci.yml)

REST API for cars registered in Romania. Send a plate number, get the VIN and technical data. Send a plate and VIN, get the expiry dates of the RCA motor insurance (with the insurer), the ITP inspection, the rovinieta road vignette and the ARR transport licence.

This repository holds the **OpenAPI 3.1 spec**, a **Postman collection** and links to the official clients.

[Română mai jos](#română)

## Clients

| Language | Package | Repository |
|:---|:---|:---|
| PHP 8.1+ | `composer require gondas33/evita-amenzi-php` | [evita-amenzi-php](https://github.com/gondas33/evita-amenzi-php) |
| Node.js / TypeScript | `npm install evita-amenzi` | [evita-amenzi-node](https://github.com/gondas33/evita-amenzi-node) |
| Python 3.10+ | `pip install evita-amenzi` | [evita-amenzi-python](https://github.com/gondas33/evita-amenzi-python) |
| n8n | `n8n-nodes-evita-amenzi` (Settings > Community nodes) | [n8n-nodes-evita-amenzi](https://github.com/gondas33/n8n-nodes-evita-amenzi) |

## Get a key

Create an account at [api.evita-amenzi.ro/portal/signup](https://api.evita-amenzi.ro/portal/signup?src=github&lang=en). You get the key as soon as you confirm your email. The test plate **`B123ABC`** is free on every key, so you can build and test your integration before buying credits.

## Quick start

```bash
curl -X POST https://api.evita-amenzi.ro/api/v1/car-details \
  -H "Content-Type: application/json" \
  -H "X-API-Key: YOUR_API_KEY" \
  -d '{"plate_number":"B123ABC"}'
```

```json
{
  "success": true,
  "data": {
    "exist": 1,
    "vin": "VF1CB0A0F20507251",
    "make": "RENAULT",
    "model": "CLIO",
    "year": 1999,
    "cc": 1149,
    "kw": 43,
    "weight": 1420,
    "seats": 5,
    "fuel": 1
  },
  "error": null,
  "meta": { "credits_used": 0, "credits_remaining": 120, "response_time_ms": 210 }
}
```

`fuel` is a code: 1 petrol, 2 diesel, 3 electric, 4 petrol + LPG, 5 petrol + alcohol, 6 hybrid (petrol), 7 hybrid (diesel), 8 other.

## Endpoints

| Endpoint | What it does | Cost |
|:---|:---|:---|
| `POST /api/v1/car-details` | VIN and technical data by plate | 1 credit per successful lookup, not found is free |
| `POST /api/v2/cars/add` | Start a documents check (plate + VIN) | 1 v2 credit |
| `GET /api/v2/cars/get?plate=` | Poll: `processing`, then `completed` with the dates | free |
| `GET /api/v2/cars/list` | Open documents tasks and v2 balance | free |
| `DELETE /api/v2/cars/delete` | Cancel an open task | free |

Documents result (`inspection_data`):

| Field | Meaning |
|:---|:---|
| `rez_aid` | RCA (motor insurance) expiry date |
| `aid_insurer` | Insurer of the current RCA policy |
| `rez_rar` | ITP (technical inspection) expiry date |
| `rez_rov` | Rovinieta expiry date, `rov_type` is its period |
| `rez_arr` | ARR transport licence status |
| `radiat` | 0 registered, 1 deregistered |

Full reference: [openapi.yaml](openapi.yaml) (also [openapi.json](openapi.json)), and the portal docs at [api.evita-amenzi.ro/portal/docs-v1](https://api.evita-amenzi.ro/portal/docs-v1).

## MCP server (AI assistants)

Remote MCP server (Streamable HTTP) at `https://api.evita-amenzi.ro/api/mcp`, header `X-API-Key: YOUR_API_KEY`. Tools: `lookup_plate`, `start_documents_check`, `get_documents_result`, `list_documents_checks`. Same prices as the REST API. Listed in the [MCP Registry](https://registry.modelcontextprotocol.io/) as `ro.evita-amenzi/romanian-plates` ([server.json](server.json)).

## Postman

Import [postman_collection.json](postman_collection.json), set the `apiKey` variable and send **Car details by plate**.

## Prices

Public list prices, VAT not included: **EUR 0.15** per successful lookup, **EUR 0.80** per documents task. Credits are prepaid by card in the portal, from EUR 50, with 5% extra credits from EUR 500 and 10% from EUR 1,000. Lookups that find nothing cost nothing. For large volumes write to office@evita-amenzi.ro.

## Errors

Every answer has `success`. On errors `error` says why and no credits are used:

| HTTP | `error` |
|:---|:---|
| 400 | `Invalid request body. plate_number is required`, `Invalid plate number format` |
| 401 | `API key is required`, `Invalid API key` |
| 402 | `Insufficient credits` (top up in the portal) |
| 403 | `API key is disabled` |
| 404 | `No vehicle data found` |
| 410 | documents task already delivered, start a new one |

---

## Română

API REST pentru mașini înmatriculate în România. Trimiți numărul de înmatriculare și primești seria de șasiu (VIN) și datele tehnice. Trimiți numărul și VIN-ul și primești data de expirare a RCA (cu asigurătorul), a ITP, a rovinietei și starea licenței ARR.

În acest repository găsești **specificația OpenAPI 3.1**, o **colecție Postman** și linkuri către bibliotecile oficiale pentru PHP, Node.js, Python și n8n (tabelul de mai sus).

**Cheie API:** îți faci cont pe [api.evita-amenzi.ro/portal/signup](https://api.evita-amenzi.ro/portal/signup?src=github) și primești cheia după ce confirmi emailul. Numărul de test **`B123ABC`** e gratuit pe orice cheie, chiar și fără credite.

**Exemplu:**

```bash
curl -X POST https://api.evita-amenzi.ro/api/v1/car-details \
  -H "Content-Type: application/json" \
  -H "X-API-Key: CHEIA_TA" \
  -d '{"plate_number":"B123ABC"}'
```

**Prețuri** (listă publică, fără TVA): **0,15 EUR** pe interogare reușită, **0,80 EUR** pe verificare de acte (v2). Creditele se cumpără din portal cu cardul, de la 50 EUR; la 500 EUR primești 5% credite în plus, la 1.000 EUR 10%. Căutările fără rezultat nu consumă credite. Pentru volume mari: office@evita-amenzi.ro.

Pagina produsului: [evita-amenzi.ro/api-inmatriculare](https://evita-amenzi.ro/api-inmatriculare).

## License

The spec, collection and examples in this repository are MIT licensed. Use of the API itself is subject to the [terms](https://evita-amenzi.ro/termeni-si-conditii/).
