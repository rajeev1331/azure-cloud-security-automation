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

| Scenario | Expected | Actual |
|---|---|---|
| Secure configuration | PASS | [result] |
| Public access enabled | FAIL | [result] |
| Encryption disabled | FAIL | [result] |
| Missing plan | FAIL | [result] |
| Malformed JSON | FAIL | [result] |

## Control Mapping

| Control | Security objective |
|---|---|
| Private access | Least privilege |
| Encryption | Data protection |
| Automated testing | Preventive security |
| Test report | Change evidence |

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

[Explain your independent understanding.]

## Status

[Enter actual completion and assessment status.]