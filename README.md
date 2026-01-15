# Markdown Export Hugo Theme

A Hugo theme that outputs clean Markdown instead of HTML, designed for LLM ingestion.

## What it does

- Outputs clean Markdown files with resolved shortcodes
- Converts `{{<ref>}}` and `{{<relref>}}` to full URLs
- Transforms `{{<highlight>}}` to standard fenced code blocks
- Converts callouts to blockquotes with bold prefixes
- Expands `{{<details>}}` blocks inline
- Generates an HTML index page with links to all Markdown files

## Usage

Add this theme to your Hugo site and build with it as an override:

```bash
hugo --theme md-hugo-theme --destination markdown-output
```

Or use the provided Makefile for testing:

```bash
make build          # Build exampleSite to output/
make serve          # Serve exampleSite locally at localhost:1313
make test           # Build and display sample output
make clean          # Remove build artifacts

# Test against your own site
make test-external SITE=/path/to/your/hugo/site
```

## Configuration

Add to your site's `hugo.toml`:

```toml
disableKinds = ["taxonomy", "term", "sitemap", "RSS"]

[outputs]
  home = ["html", "md"]  # HTML index + Markdown
  section = ["md"]
  page = ["md"]

[mediaTypes]
  [mediaTypes."text/markdown"]
    suffixes = ["md"]

[outputFormats]
  [outputFormats.md]
    mediaType = "text/markdown"
    baseName = "index"
    isPlainText = true
    notAlternative = true
```

## Supported Shortcodes

| Shortcode | Output |
|-----------|--------|
| `{{<ref "path">}}` | Full URL to the Markdown file |
| `{{<relref "path">}}` | Full URL to the Markdown file |
| `{{<highlight lang>}}` | Fenced code block with language |
| `{{<callout type>}}` | Blockquote with bold prefix |
| `{{<details summary="...">}}` | Bold summary + expanded content |

## License

Apache 2.0
