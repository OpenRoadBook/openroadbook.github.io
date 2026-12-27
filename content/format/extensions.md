---
title: Extensions
---

The ORB schema provides a structured `extensions` object for vendor or community extensions. Keys are namespaced: e.g. `acme.nav`.

Examples:

- ACME navigation extension: `/demos/demo-extensions-acme.orb.json`
- TrailCo weather extension: `/demos/demo-extensions-weather.orb.json`

Rules:

- Extension property names MUST match `^[a-z0-9]+\.[A-Za-z0-9_]+$`.
- Extensions live under `extensions` and are optional; they must not be used to store core ORB fields.
