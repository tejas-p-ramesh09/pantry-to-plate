import logging

from fastapi import FastAPI

from pantry_to_plate.config import Settings
from pantry_to_plate.health import router as health_router


def create_app(settings: Settings | None = None) -> FastAPI:
    settings = settings or Settings()
    logging.basicConfig(format="%(asctime)s %(levelname)s %(name)s: %(message)s")
    logging.getLogger("pantry_to_plate").setLevel(settings.log_level)

    app = FastAPI(title="Pantry to Plate")
    app.include_router(health_router)
    return app


app = create_app()
