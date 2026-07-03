from app.database.database import Base, engine
from app.utils.logger import logger


def init_db() -> None:
    """
    Create all database tables.
    """
    logger.info("Initializing database...")
    Base.metadata.create_all(bind=engine)
    logger.info("Database initialized successfully.")