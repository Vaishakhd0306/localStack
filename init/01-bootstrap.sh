#!/usr/bin/env bash

set -euo pipefail

TABLE_NAME="${TABLE_NAME:-EmployeeAttendance}"
SEED_FILE="/usr/local/share/localstack/attendance-seed.json"

echo "Creating DynamoDB table: ${TABLE_NAME}"

if ! awslocal dynamodb describe-table --table-name "${TABLE_NAME}" >/dev/null 2>&1; then
  awslocal dynamodb create-table \
    --table-name "${TABLE_NAME}" \
    --attribute-definitions \
      AttributeName=employee_id,AttributeType=S \
      AttributeName=work_date,AttributeType=S \
    --key-schema \
      AttributeName=employee_id,KeyType=HASH \
      AttributeName=work_date,KeyType=RANGE \
    --billing-mode PAY_PER_REQUEST >/dev/null
fi

awslocal dynamodb wait table-exists --table-name "${TABLE_NAME}"

if [ -f "${SEED_FILE}" ]; then
  echo "Seeding data from ${SEED_FILE}"
  awslocal dynamodb batch-write-item --request-items "file://${SEED_FILE}" >/dev/null
fi

echo "LocalStack bootstrap complete"
