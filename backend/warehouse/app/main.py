import os
from typing import List
from fastapi import FastAPI, Depends, HTTPException
from pydantic import BaseModel
from pymongo import MongoClient
from pymongo.database import Database

# Init
app = FastAPI()

# Test endpoint
@app.get('/test-warehouse/')
async def test():
    return "Hello there, warehouse"

# Mongodb connection
mongo_uri = os.getenv("MONGO_URI", "mongodb://localhost:27017")
client = MongoClient(mongo_uri)
db = client["items"]

# Init db
def get_db() -> Database:
    from main import db
    return db


# Base Model Order
class Reservation(BaseModel):
    nr_order: int
    amount: int

class Orders(BaseModel):
    item_id: int
    stock: int
    reservation : List[Reservation]

# Test get Items
@app.get('/items/', response_model = List[Order], status_code=200)
async def get_items(db: Database = Depends(get_db)):
    res = db.items.find()
    if not res:
        raise HTTPException(status_code=404, detail="Not found")
    for doc in res:
        doc.pop('_id', None)
    return res

