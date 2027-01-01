from fastapi import FastAPI
from pydantic import BaseModel, Field

app = FastAPI()
accounts = []

@app.get("/health")
def health_check():
    return {"status":"healthy"}

@app.get("/info")
def app_info():
    return {"name": "FinLedger", 
            "version": "1.0.0",
            "status": "running"
            }


class AccountCreate(BaseModel):
    name: str = Field(min_length=1, max_length=100)
    bank: str = Field(min_length=3, max_length=50)
    balance: int = Field(ge=0)

@app.post("/accounts")
def create_account(account: AccountCreate):
    accounts.append(account)
    return account

@app.get("/accounts")
def get_accounts():
    return accounts