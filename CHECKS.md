# Checks

Run all: ./checks.sh

| id | command | expected | evidence |
|----|---------|----------|----------|
| C1 | git diff --check | exit 0 | logs/diff-check.txt |

A check counts as passing only with its evidence file present and showing exit 0.
