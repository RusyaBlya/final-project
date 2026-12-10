# final-project Шабалин Руслан
OOOOOO HEEEEEEEEEEEEEEEEL YEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAH
# Итоговый облачный проект (CI/CD + Kubernetes + Terraform)

Версия приложения: **1.0**

## 1. Назначение и схема компонентов
Проект представляет собой веб-приложение на базе Flask, упакованное в Docker-образ и проверяемое через сквозной pipeline GitHub Actions с развёртыванием в локальном кластере Kubernetes (`kind`).

Схема компонентов:
`GitHub Repository` -> `GitHub Actions (unit-tests, iac-check, k8s-smoke)` -> `Docker build (cloud-demo:final)` -> `kind cluster` -> `Deployment + Service` -> `Smoke test /health`

## 2. Локальный запуск и пример ответа /health
```bash
pip install -r requirements-dev.txt
python -m pytest -q
python app.py
