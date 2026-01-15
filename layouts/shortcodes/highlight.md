{{- $lang := .Get 0 | default "" }}
```{{ $lang }}
{{ .Inner }}
```
