---
title: "Usage — OpenRoadBook format"
description: "Step-by-step usage guide: build an ORB file from the simplest form up to advanced features. Includes a worked demo based on the official sample."
slug: "usage"
---

## Quick start — the smallest valid ORB

An OpenRoadBook (ORB) document is a JSON file that describes event metadata and one or more stages composed from ordered entries. JSON is the canonical interchange format; YAML may be emitted by tooling as an optional view for convenience. The smallest valid file contains `meta` and a single `stages` or `entries` block.

```json
{
  "meta": {
    "format": "OpenRoadBook",
    "version": "1.0"
  },
  "stages": [
    {
      "id": "stage_1",
      "title": "Simple test",
      "entries": [
        {
          "km": 0,
          "tulip": "start",
          "notes": "Start here"
        }
      ]
    }
  ]
}
```

Save as `my-first.orb.json` and validate against the published JSON Schema `/schemas/orb.schema.json`.

## Add event metadata

Enhance `meta` with human metadata used by tools and renderers:

```json
{
  "meta": {
    "format": "OpenRoadBook",
    "version": "1.0",
    "id": "orb-demo-001",
    "title": "Montseny Demo",
    "date": "2025-11-01",
    "units": "km",
    "profile": "adventure"
  }
}
```

## Entry fields — build from basics

Expand an entry with the common fields used in practice:

```json
{
  "entries": [
    {
      "km": 12.35,
      "tulip": "turn_left",
      "cap": 270,
      "notes": "Gravel, caution rocks",
      "symbols": ["danger2", "jump"],
      "waypoint": { "lat": 41.12345, "lon": 2.12345 }
    }
  ]
}
```

- `km`: cumulative distance in `meta.units` (float).
- `tulip`: symbolic ID for the navigation diagram.
- `cap`: compass heading (0–359).
- `notes`: free-form instructions or comments.
- `symbols`: array of extra registry IDs (hazards/services).
- `waypoint`: optional coordinate object for mapping.

## Branches & alternatives

When a stage has optional routes or detours, use `branches` and `alternatives` to represent them without duplicating the entire stage.

Short alternative (skip-to):

```json
[
  {
    "id": "m10",
    "km": 88.8,
    "alternatives": [
      {
        "skip_to": "m14",
        "tulip": { "symbol": "exit-left" }
      }
    ]
  }
]
```

Full branch referenced by id:

```json
{
  "branches": [
    {
      "id": "scenic_route",
      "continue_to": "m11",
      "instructions": [
        { "km": 90.1, "notes": "Twisty road" },
        { "km": 120, "notes": "Beautiful views" }
      ]
    }
  ]
}
```

## Time windows and constraints

Time hints allow renderers to display expected arrival or validation checks:

```json
{
  "time": {
    "earliest": "08:20",
    "latest": "09:20"
  }
}
```

Treat `time` as either a single latest (shorthand) or a window.

## Locations & alternative coordinate systems

You can provide rich location references:

```json
{
  "location": {
    "name": "Coll de Sant Marçal",
    "lat": 41.345,
    "lon": 2.345,
    "pluscode": "8FW4V+2V",
    "what3words": "index.card.route"
  }
}
```

## Extensions & vendor namespaces

The schema allows extension blocks for renderer previews, analytics, or partner data. Common practice is to use a namespaced key like `corbs.render` or `orb.analytics`.

```json
{
  "meta": {
    "extensions": {
      "corbs.render": {
        "preview": true
      },
      "orb.analytics": {
        "track": true
      }
    }
  }
}
```

Extensions are intentionally permissive; validators should ignore unknown extension blocks unless a profile mandates them.

## Worked example — folding the Montseny demo

The official demo (`/demos/demo.orb.json`) demonstrates a realistic event with `meta`, `stages`, `branches`, and `extensions`. Use it as a tutorial by validating it and stepping through the sections:

- Download: `/demos/demo.orb.json`
- Schema: `/schemas/orb.schema.json`

Steps to follow:

1. Open the demo file and locate the `meta` block. Confirm `profile: adventure` and `units: km`.
2. Inspect the `stages` list; identify the trunk (`entries`) and any `branches` or `alternatives`.
3. Validate with `ajv` or your preferred JSON Schema tool:

```bash
npx ajv validate -s https://openroadbook.com/schemas/orb.schema.json -d demos/demo.orb.json --spec=draft2020
```

4. Modify a small section (e.g., change a `notes` field), revalidate, and render with your local tooling.

## Coverage vs. JSON Schema

This Usage page aims to illustrate each practical feature in the JSON Schema. If you find a schema keyword or block not covered here, tell me which one and I'll add a concrete example.

## Where this page replaces the demo

The previous `Demo Roadbook` page is folded into this Usage guide as the worked example above. The demo file remains available for download; this guide explains how to use it step-by-step.

---

Last updated: 2025-12-10
