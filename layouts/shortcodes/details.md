{{- $summary := .Get "summary" | default "Details" -}}
**{{ $summary }}**

{{ .Inner | markdownify }}
