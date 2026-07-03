from contextlib import asynccontextmanager

from fastapi import FastAPI

from app.database.init_db import init_db
from app.utils.logger import logger


@asynccontextmanager
async def lifespan(app: FastAPI):
    logger.info("Starting AI Business Analytics Platform...")

    init_db()

    yield

    logger.info("Shutting down AI Business Analytics Platform...")