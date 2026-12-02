#!/bin/bash
set -e

echo "=== Iniciando pruebas automatizadas de seguridad ==="

if grep -rn "AKIA[0-9A-Z]\{16\}" iac/; then
  echo "ERROR: Se detectaron credenciales AWS expuestas en el codigo."
  exit 1
fi
echo "[OK] Sin credenciales expuestas en el repositorio."

if grep -rn "from_port.*=.*22" iac/security.tf; then
  echo "ERROR: El puerto SSH (22) no debe estar abierto."
  exit 1
fi
echo "[OK] Puerto SSH (22) cerrado."

grep -q 'http_tokens.*=.*"required"' iac/main.tf
echo "[OK] IMDSv2 obligatorio habilitado."

grep -q 'encrypted.*=.*true' iac/main.tf
echo "[OK] Cifrado de volumen EBS habilitado."

grep -q 'cw-least-privilege' iac/security.tf
echo "[OK] Politica IAM de minimo privilegio configurada."

echo "=== Todas las pruebas de seguridad pasaron exitosamente ==="
