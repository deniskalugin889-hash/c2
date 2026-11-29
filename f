mkdir -p app tests .github/workflows

def add(a, b):
    return a - b  # БАГ: должно быть a + b

from app.calculator import add

def test_add():
    assert add(2, 3) == 5

name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: '3.12'
      - name: Install dependencies
        run: pip install pytest
      - name: Run tests
        run: pytest -v

git add .
git commit -m "test: add failing test for add() (RED)"
git push origin main
