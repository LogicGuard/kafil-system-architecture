#!/usr/bin/env node
"use strict";

/**
 * Compile and verify all KAFIL JSON Schema 2020-12 contracts.
 * This proves schema compilation and reference resolution only; it does not
 * validate application payload samples or replace provider/consumer contract tests.
 */
const fs = require("node:fs");
const path = require("node:path");
const Ajv2020 = require("ajv/dist/2020").default;
const addFormats = require("ajv-formats");

const ROOT = path.resolve(__dirname, "..");
const SCHEMA_DIR = path.join(ROOT, "interfaces", "json-schema");
const EXPECTED_DRAFT = "https://json-schema.org/draft/2020-12/schema";

function main() {
  const files = fs.readdirSync(SCHEMA_DIR)
    .filter((name) => name.endsWith(".schema.json"))
    .sort();

  if (files.length === 0) {
    throw new Error("No JSON Schema files found in " + SCHEMA_DIR);
  }

  const schemas = [];
  const failures = [];
  const ids = new Map();

  for (const file of files) {
    const fullPath = path.join(SCHEMA_DIR, file);
    let schema;
    try {
      schema = JSON.parse(fs.readFileSync(fullPath, "utf8"));
    } catch (error) {
      failures.push(file + ": invalid JSON: " + error.message);
      continue;
    }

    if (schema.$schema !== EXPECTED_DRAFT) {
      failures.push(file + ": expected $schema " + EXPECTED_DRAFT);
    }
    if (typeof schema.$id !== "string" || schema.$id.trim() === "") {
      failures.push(file + ": missing non-empty $id");
    } else if (ids.has(schema.$id)) {
      failures.push(file + ": duplicate $id " + schema.$id + " also used by " + ids.get(schema.$id));
    } else {
      ids.set(schema.$id, file);
    }

    schemas.push({ file, schema });
  }

  const ajv = new Ajv2020({
    allErrors: true,
    strict: true,
    validateSchema: true,
    allowUnionTypes: true, // JSON Schema 2020-12 permits valid type unions; Ajv strict validation remains enabled.
    messages: true,
  });
  addFormats(ajv);

  // Register every schema first so cross-schema $ref values can resolve.
  for (const entry of schemas) {
    try {
      ajv.addSchema(entry.schema);
    } catch (error) {
      failures.push(entry.file + ": schema registration failed: " + error.message);
    }
  }

  for (const entry of schemas) {
    try {
      const validator = entry.schema.$id
        ? ajv.getSchema(entry.schema.$id)
        : ajv.compile(entry.schema);
      if (!validator) {
        failures.push(entry.file + ": schema did not compile or resolve");
        continue;
      }
      console.log("PASS " + entry.file);
    } catch (error) {
      failures.push(entry.file + ": " + error.message);
    }
  }

  if (failures.length > 0) {
    console.error("FAIL JSON Schema validation: " + failures.length + " issue(s)");
    for (const failure of failures) console.error("- " + failure);
    return 1;
  }

  console.log("PASS JSON Schema validation: " + schemas.length + "/" + schemas.length + " schemas compiled; all registered references resolved.");
  console.log("Scope: Draft 2020-12 compilation only; payload examples, business semantics and provider/consumer compatibility remain separate tests.");
  return 0;
}

try {
  process.exitCode = main();
} catch (error) {
  console.error(error.stack || error.message || String(error));
  process.exitCode = 2;
}
