from fastapi import FastAPI

app = FastAPI(
    title="RepairFlow API",
    description="Device repair management system",
    version="1.0.0"
)

@app.get("/")
def home():
    return {"message": "Welcome to RepairFlow API"}