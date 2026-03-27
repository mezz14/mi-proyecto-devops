#!/bin/bash
BUCKET="mi-bucket-devops-mydr"
echo "Iniciando despliegue a S3..."
aws s3 sync src/ s3://$BUCKET --delete
if [ $? -eq 0 ]; then
    echo "Despliegue exitoso 🚀"
else
    echo "Error en despliegue ❌"
fi
