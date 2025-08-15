/**
 * @file Parser for HL7 2.5.1
 * @author Joe MacInnes
 * @license MIT
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

module.exports = grammar({
  name: "hl7",

  rules: {
    // TODO: add the actual grammar rules
    source_file: $ => "ello"
  }
});
