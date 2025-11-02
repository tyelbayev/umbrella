{{- define "promaddon.labels" -}}
release: {{ .Values.promRelease | quote }}
{{- end -}}
