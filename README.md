# LocalStack Docker Setup

This folder now contains a self-contained LocalStack setup for DynamoDB.

## What it does

- Starts LocalStack with DynamoDB enabled on `http://localhost:4566`
- Creates the `EmployeeAttendance` table automatically
- Seeds the table using `attendance-seed.json`
- Starts `dynamodb-admin` on `http://localhost:8001` so the data can be viewed in a browser
- Uses `us-east-1` consistently across the stack

## Run it

```bash
docker compose up -d
```

Then open:

- LocalStack endpoint: `http://localhost:4566`
- DynamoDB viewer UI: `http://localhost:8001`

If either port is already in use, override it when starting:

```bash
LOCALSTACK_HOST_PORT=4567 DYNAMODB_ADMIN_HOST_PORT=8002 docker compose up -d
```

## LocalStack Account Requirement

On March 25, 2026, `localstack/localstack:latest` prompts for either:

- a valid `LOCALSTACK_AUTH_TOKEN`, or
- `LOCALSTACK_ACKNOWLEDGE_ACCOUNT_REQUIREMENT=1`

This compose file defaults the acknowledgment flag to `1` so the stack can start without extra setup right now. LocalStack's own log message says that snooze only lasts until **April 6, 2026**, so for a durable team setup you should provide a real `LOCALSTACK_AUTH_TOKEN`.

## Stop it

```bash
docker compose down
```

To also remove persisted LocalStack data:

```bash
docker compose down -v
```

## Verify from the CLI

```bash
docker compose exec localstack awslocal dynamodb scan --region us-east-1 --table-name EmployeeAttendance
```

## Sharing with others

Dockerizing this makes it easy for everyone to run the same stack locally, but it does **not** automatically make it publicly reachable.

If the goal is "everyone on the team can use the same running instance", you have two practical options:

1. Run this compose stack on a shared VM or dev server and expose the host ports you choose for LocalStack and `dynamodb-admin`
2. Run it on one machine and share that machine over your LAN or through a tunnel/reverse proxy

If you expose it beyond your local machine, add access control in front of it. Neither LocalStack nor `dynamodb-admin` should be placed on the public internet without protection.
