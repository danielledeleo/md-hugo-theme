---
title: Links
description: Internal link resolution examples
---

## Internal Links with ref

The `ref` shortcode resolves to full URLs, making each file self-contained.

### Examples

Link to another page: [Shortcode Reference]({{<ref "docs/shortcodes.md">}})

Link to a section index: [Documentation]({{<ref "docs/_index.md">}})

Link to the home page: [Home]({{<ref "/_index.md">}})

## Why Full URLs?

When a Markdown file is passed to an LLM without additional context, relative links like `../shortcodes.md` are meaningless. Full URLs like `https://example.com/docs/shortcodes/` provide:

1. Clear indication of the source
2. Actionable links the LLM can reference
3. Self-contained documents that work in isolation

## relref Shortcode

The `relref` shortcode also resolves to full URLs in this theme (same behavior as `ref`):

See also: [Code Examples]({{<relref "docs/code.md">}})
