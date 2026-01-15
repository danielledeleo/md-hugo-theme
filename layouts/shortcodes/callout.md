{{- $type := .Get 0 | default "note" -}}
{{- $label := $type | title -}}
> **{{ $label }}:** {{ .Inner | markdownify }}
