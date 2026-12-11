{{/*
Chart name.
*/}}
{{- define "open-terminal.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Chart name and version as used by the chart label.
*/}}
{{- define "open-terminal.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Name shared by every resource of a machine: <release>-<machine>.
Call with (dict "root" $ "machine" $m).
*/}}
{{- define "open-terminal.machineName" -}}
{{- printf "%s-%s" .root.Release.Name .machine.name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Selector labels of a machine's pods.
*/}}
{{- define "open-terminal.selectorLabels" -}}
app.kubernetes.io/name: {{ include "open-terminal.name" .root }}
app.kubernetes.io/instance: {{ .root.Release.Name }}
app.kubernetes.io/component: {{ .machine.name }}
{{- end }}

{{/*
Common labels of a machine's resources.
*/}}
{{- define "open-terminal.labels" -}}
helm.sh/chart: {{ include "open-terminal.chart" .root }}
{{ include "open-terminal.selectorLabels" . }}
{{- if .root.Chart.AppVersion }}
app.kubernetes.io/version: {{ .root.Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .root.Release.Service }}
{{- end }}

{{/*
A machine entry merged over machineDefaults, as YAML (use with fromYaml).
Call with (dict "root" $ "machine" <entry>).
*/}}
{{- define "open-terminal.machine" -}}
{{- $m := mergeOverwrite (deepCopy .root.Values.machineDefaults) (deepCopy .machine) -}}
{{- $_ := required "every entry of machines needs a name" $m.name -}}
{{- toYaml $m }}
{{- end }}
