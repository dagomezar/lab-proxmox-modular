#!/bin/bash

echo "🚀 Iniciando validación y despliegue..."

# 1. Formatear el código
terraform fmt -recursive

# 2. Validar sintaxis
if terraform validate; then
    echo "✅ Código válido. Generando plan..."
    
    # 3. Plan y despliegue automático
    terraform apply -auto-approve
else
    echo "❌ Error de validación. Revisa el código antes de continuar."
    exit 1
fi
