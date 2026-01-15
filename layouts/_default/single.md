{{- define "main" -}}
---
title: {{ .Title }}
{{- with .Description }}
description: {{ . }}
{{- end }}
---

{{ .RawContent }}
{{- end -}}
