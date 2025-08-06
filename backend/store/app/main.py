import os
from typing import List
from fastapi import FastAPI, Depends, HTTPException
from pydantic import BaseModel
from pymongo import MongoClient
from pymongo.database import Database

# Init
app = FastAPI()

# Test endpoint
@app.get('/test-store/')
async def test():
    return "Hello there, store"

# Mongodb connection
mongo_uri = os.getenv("MONGO_URI", "mongodb://localhost:27017")
client = MongoClient(mongo_uri)
db = client["orders"]

# Init db
def get_db() -> Database:
    from main import db
    return db


# Base Model Order
class OrderItem(BaseModel):
    id: int
    amount: int

class Order(BaseModel):
    user_id: int
    nr_order: int
    order : List[OrderItem]

# Test get Orders
@app.get('/orders/', response_model = List[Order], status_code=200)
async def get_orders(db: Database = Depends(get_db)):
    res = db.orders.find()
    if not res:
        raise HTTPException(status_code=404, detail="Not found")
    for doc in res:
        doc.pop('_id', None)
    return res

