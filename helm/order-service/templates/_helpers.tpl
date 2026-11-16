{{- define "app.name" -}}
{{- .Chart.Name }}
{{- end }}

{{- define "app.dbEnv" -}}
- name: ORDER_DB_SSLMODE
  value: require
- name: ORDER_DB_HOST
  valueFrom:
    secretKeyRef:
      name: order-db
      key: host
- name: ORDER_DB_READ_HOST
  valueFrom:
    secretKeyRef:
      name: order-db
      key: reader
- name: ORDER_DB_PORT
  valueFrom:
    secretKeyRef:
      name: order-db
      key: port
- name: ORDER_DB_USER
  valueFrom:
    secretKeyRef:
      name: order-db
      key: username
- name: ORDER_DB_PASSWORD
  valueFrom:
    secretKeyRef:
      name: order-db
      key: password
- name: ORDER_DB_NAME
  valueFrom:
    secretKeyRef:
      name: order-db
      key: dbname
- name: JWT_SECRET
  valueFrom:
    secretKeyRef:
      name: order-application
      key: jwt
{{- end }}
