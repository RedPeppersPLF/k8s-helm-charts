{{- define "mcp-auth.selectorLabels" -}}
app.kubernetes.io/name: mcp-auth
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "mcp-auth.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{ include "mcp-auth.selectorLabels" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}
