# OpenCRM AI Toolkit

[English](README.md) · Versión 0.1.0 · MIT

CRM autoalojado de marca blanca. Cada organización tiene una clave independiente y un archivo SQLite propio. El tablero permite registrar contactos, buscar por nombre o correo y mover oportunidades entre etapas. Cada movimiento queda registrado.

## Instalación

Con Python 3.12, desde la carpeta del proyecto:

```sh
python -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
python -m crm.storage "Estudio Demo"
python -m uvicorn crm.api:app
```

En Windows activa el entorno con `.venv\Scripts\activate`. Guarda la clave generada y úsala en http://127.0.0.1:8000. Para usar contenedores ejecuta `docker compose up --build -d` y luego `docker compose exec crm python -m crm.storage "Estudio Demo"`. El volumen conserva la información.

Consulta la [guía de personalización y API](docs/workspace.md), las [decisiones técnicas](ARCHITECTURE.md) y el [roadmap](ROADMAP.md).
