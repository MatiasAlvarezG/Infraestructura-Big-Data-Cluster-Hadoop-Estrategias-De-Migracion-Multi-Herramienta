#!/bin/bash
# cargar_template.sh

export template_id=$(curl -X POST \
  -F "template=@/opt/nifi/nifi-current/templates/template_proyecto_matias_alvarez.xml" \
  -F "disconnectedNodeAcknowledged=true" \
  "http://$(hostname -I | awk '{print $1}'):8080/nifi-api/process-groups/root/templates/upload" | \
grep -oP '(?<=<id>).*?(?=</id>)')

if [ -z "$template_id" ]; then
  echo "Error::: No se pudo obtener el ID del template. En caso que el error persista inserte manualmente el Template"
  exit 1
fi

curl -X POST \
  http://$(hostname -I | awk '{print $1}'):8080/nifi-api/process-groups/root/template-instance \
  -H "Content-Type: application/json" \
  -d "{
        \"templateId\": \"$template_id\",
        \"originX\": 0,
        \"originY\": 0
      }"

if [ $? -eq 0 ]; then
  printf "\nINFO ::: Se cargo exitosamente el Template."
else
  echo "ERROR ::: No se pudo cargar el Template. En caso que el error persista inserte manualmente el Template."
  exit 1
fi
exit 0
