{{- define "nginx.name" -}}
{{- .Chart.Name -}}
{{- end -}}

{{- define "nginx.fullname" -}}
{{- .Release.Name -}}
{{- end -}}

{{- define "nginx.selectorLabels" -}}
app.kubernetes.io/name: {{ include "nginx.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
