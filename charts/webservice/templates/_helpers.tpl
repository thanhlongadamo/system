{{- define "webservice.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "webservice.fullname" -}}
{{- if .Values.nameOverride -}}
{{- .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{- define "webservice.labels" -}}
app.kubernetes.io/name: {{ include "webservice.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app: {{ include "webservice.name" . }}
{{- end -}}

{{- define "webservice.selectorLabels" -}}
app: {{ include "webservice.name" . }}
{{- end -}}
