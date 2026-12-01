# Azure Cloud Security Guardrails

## Overview

An Azure-oriented local security automation lab
that evaluates simulated infrastructure changes
before deployment.

## Business Problem

Insecure storage configurations can expose
sensitive information or disable encryption.

This project demonstrates preventive security
checks using Terraform and Python.

## Architecture

Terraform configuration
    -> Terraform plan
    -> JSON representation
    -> Python security checker
    -> PASS or FAIL
    -> Test evidence

## Technologies

- Terraform
- Python 3
- Bash
- Git
- GitHub

## Security Controls

- Public access must be disabled.
- Encryption must be enabled.
- Missing or invalid input must be rejected.

## How to Run

```bash
terraform init
terraform validate
bash run-tests.sh
```

## Test Results

Verified on 30 November 2026 from commit 752ebaa.

| Scenario | Expected | Actual | Exit Code |
|---|---|---|---|
| Secure configuration | PASS | PASS | 0 |
| Public access enabled | FAIL | FAIL | 1 |
| Encryption disabled | FAIL | FAIL | 1 |
| Missing plan | FAIL | FAIL | 1 |
| Malformed JSON | FAIL | FAIL | 1 |

All five automated security tests passed.
Overall test script exit code: 0.


## Control Mapping

| Control | Security objective |
|---|---|
| Private access | Least privilege |
| Encryption | Data protection |
| Automated testing | Preventive security |
| Test report | Change evidence |


## Automated Pull Request Security Checks

Implemented: 1 December 2026

- Automatic security testing on pull requests targeting main.
- Manual workflow execution remains available.
- Read-only repository permissions.
- Five automated security tests passed locally and in CI.

Pull Request:
https://github.com/rajeev1331/azure-cloud-security-automation/pull/1

### Limitations

Mandatory merge protection is not configured.
The project uses simulated infrastructure.
No actual Azure resources are deployed.


## Evidence

See the evidence directory for actual
test results and sanitized screenshots.

## Limitations

This is a local simulation using terraform_data.
It does not deploy Azure resources or enforce
real Azure Policy.

The control mapping is illustrative and does
not establish regulatory compliance.

## Lessons Learned

- Terraform plan previews infrastructure changes without deploying them.
- Python checks security configurations before deployment.
- Missing or invalid input must be rejected.
- Automated tests help detect insecure configurations.
- Security reports provide reproducible audit evidence.

## Status

- Local implementation completed.
- Fresh GitHub clone verified on 30 November 2026.
- All five security tests passed.
- No Azure resources deployed.
- Independent skill assessment pending.
