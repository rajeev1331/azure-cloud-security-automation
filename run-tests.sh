#!/usr/bin/env bash

set -euo pipefail

date -u
terraform version
python3 --version

terraform init -input=false
terraform fmt -check
terraform validate

terraform plan -input=false -out=safe.plan
terraform show -json safe.plan > safe.json

terraform plan -input=false \
  -var="public_access=true" -out=unsafe.plan
terraform show -json unsafe.plan > unsafe.json

terraform plan -input=false \
  -var="encryption=false" -out=unencrypted.plan
terraform show -json unencrypted.plan > unencrypted.json

printf '%s\n' 'invalid-json' > malformed.json

test ! -e missing-test.json

run_test() {
    local file="$1"
    local expected="$2"
    local actual=0
    local output
    local expected_text

    if output=$(python3 check.py "$file"); then
        actual=0
    else
        actual=$?
    fi

    if [ "$expected" -eq 0 ]; then
        expected_text="PASS"
    else
        expected_text="FAIL"
    fi

    echo "$file: $output, exit code=$actual"

    if [ "$actual" -ne "$expected" ] ||
       [ "$output" != "$expected_text" ]; then
        echo "TEST FAILED"
        exit 1
    fi

    echo "TEST PASSED"
}

run_test safe.json 0
run_test unsafe.json 1
run_test unencrypted.json 1
run_test missing-test.json 1
run_test malformed.json 1

echo "ALL SECURITY TESTS PASSED"