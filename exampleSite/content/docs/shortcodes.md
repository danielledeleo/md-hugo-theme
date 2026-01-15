---
title: Shortcode Reference
description: Complete reference for all supported shortcodes
---

## Callouts

Use callouts to highlight important information.

{{<callout note>}}
This is a note callout. Use it for supplementary information.
{{</callout>}}

{{<callout warning>}}
This is a warning callout. Use it for potential issues.
{{</callout>}}

{{<callout tip>}}
This is a tip callout. Use it for helpful suggestions.
{{</callout>}}

## Details

Use details for content that can be collapsed in HTML but should be visible in Markdown.

{{<details summary="Click to expand">}}
This content is inside a details block. In the Markdown output, it appears as a bold header followed by the content, ensuring nothing is hidden from LLMs.
{{</details>}}

## Links

Internal links are resolved to full URLs:

- See the [code examples]({{<ref "docs/code.md">}})
- Back to [documentation index]({{<ref "docs/_index.md">}})
- Return to [home]({{<ref "/_index.md">}})
