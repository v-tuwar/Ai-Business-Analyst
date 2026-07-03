from fastapi import APIRouter

router = APIRouter(tags=["Health"])


@router.get("/health")
def health():
    return {
        "status": "healthy",
        "service": "AI Business Analytics Platform",
        "version": "1.0.0"
    }


@router.get("/ready")
def ready():
    return {
        "ready": True
    }