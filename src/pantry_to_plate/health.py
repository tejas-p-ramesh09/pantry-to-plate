from fastapi import APIRouter

router = APIRouter()


@router.get("/health")
async def health() -> dict[str, str]:
    """Report that the process is running. This doesn't check the database."""
    return {"status": "ok"}
