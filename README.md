# site-agent-armv7-prebuild

Prebuilds native Node.js modules (serialport, sqlite3, modbus-serial) for armv7 platform.

## Usage

1. Update `package.json` and `package-lock.json` from main repo
2. Push to trigger build
3. Image pushed to: `public.ecr.aws/u2s9f6e6/ensights/site-agent-prebuild:latest-armv7`

## Setup

Requires `AWS_GITHUB_ROLE` repository variable for ECR access.
