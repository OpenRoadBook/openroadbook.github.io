# TASK: Update the OpenRoadBook website, documentation, and schema to reflect that JSON is the ONLY canonical serialisation format for ORB, and introduce a structured extensibility mechanism using a dedicated `extensions` object with vendor-prefixed keys.

Apply all changes consistently across:
- ORB specification pages,
- schema documentation,
- format introduction,
- examples,
- and the ORB/GPX rationale page.

Remove all references to YAML.  
Ensure the final documentation is JSON-only, strict, and extensible.

---

## 1. Canonical Serialisation Rules

Update the documentation to state clearly:

- **ORB documents are encoded exclusively as JSON.**
- JSON is the **only canonical serialisation** of the ORB object model.
- All ORB documents MUST validate against `orb.schema.json`.
- Editors, authoring tools, or converters MAY exist, but MUST emit JSON as the final persisted form.
- No alternative syntaxes (YAML, TOML, XML, etc.) are part of the standard.

Add rationale:
- JSON is unambiguous.
- JSON Schema defines the model precisely.
- JSON is universally supported and avoids YAML-style ambiguity.
- A standard requires one stable, canonical representation.

---

## 2. Remove YAML from the Specification

Delete or rewrite any section that:
- references YAML as “native” or “alternative format”,
- shows YAML examples,
- describes YAML parsing, validation, or benefits.

[ ] Rewrite **all examples** to canonical JSON.

---

## 3. Update ORB/GPX Rationale

Review the GPX explanation so that it expresses:

- ORB is a JSON-based canonical representation of roadbooks.
- GPX cannot represent a full roadbook; it can only represent **one possible geometric projection** of its routes.
- The ORB standard **does not define any mapping** to GPX.
- GPX exports are tooling-level, lossy projections intended only for compatibility with GPS devices.
- ORB is the model; JSON is the format; GPX is an optional projection.

Preserve the TL;DR:
> “Yes, you can encode a full roadbook in GPX extensions; no, you probably shouldn’t.”

---

## 4. JSON Schema Improvements (orb.schema.json)

Apply the following corrections:

### 4.1 Version field typing
Change `meta.openroadbook` from:
```json
"type": ["number","string"]
```

Optionally include a regex pattern.

### 4.2 Strictness and predictable validation

Review objects using `additionalProperties`.

- Use `additionalProperties: false` for all core objects unless extensibility is intentional.
- Avoid silent typos or schema drift.

### 4.3 Coordinates

- Switch to { "lat": ..., "lon": ... }, update schema + docs consistently.

### 4.4 Add structured EXTENSIBILITY via extensions object

Introduce a new reusable schema definition:

## 5. Object Model vs Serialisation

Add a section that clarifies:

- ORB defines a conceptual object model (stages, branches, instructions, hazards, etc.).
- JSON is the single normative encoding of that model because JSON Schema is the canonical representation of the model.
- All tools MUST read and write JSON; internal representations may vary.
- JSON is the interoperable form; everything else is implementation detail.

## 6. Update All Examples

Rewrite all examples as clean, canonical JSON.

Examples must:

conform to the schema,
- be realistic and illustrative,
- avoid optional fields unless needed,
- avoid commentary about YAML.
- Ensure that nested structures (e.g., stages → branches → instructions) are clearly represented.

## 7. Remove Remaining YAML Language

Search for and delete or replace all references to "YAML format" or "human-readable".
- The final documentation must not suggest YAML is a supported ORB format, even indirectly.
- The final documentation must not suggest the serialisation is intended to be human-readable.


## 8. Final Objective

After changes:

- ORB’s data model is defined with JSON Schema because it can express all the structural and validation rules the format needs, and is widely supported across languages and tools. Given that the model is defined in terms of the JSON data model, we adopt JSON as the single canonical serialisation format: it is the native representation of JSON Schema, universally supported, and avoids the ambiguity and complexity that come with multiple syntaxes.
- The schema, documentation, and examples are aligned with this fact.
- The GPX rationale clearly states that GPX is a lossy projection produced by tooling.
- The documentation is consistent, strict, and free from YAML-based ambiguity.
- There are no contradictions or dual-format messaging.

Apply all changes directly across the content.

