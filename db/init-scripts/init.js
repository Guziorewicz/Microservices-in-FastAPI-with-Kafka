db = db.getSiblingDB('store_users');
db.store_users.insertMany([
    {
        "id": 1,
        "email": "pit@mail.com"
    },
    {
        "id": 2,
        "email": "max@mail.com"
    }
]);

db = db.getSiblingDB('warehouse_users');
db.warehouse_users.insertMany([
    {
        "id": 1,
        "email": "tom@mail.com"
    },
    {
        "id": 2,
        "email": "joe@mail.com"
    }
]);

db = db.getSiblingDB('orders');
db.orders.insertOne({
    "user_id": 1,
    "nr_order" : 100,
    "order": [
        {
            "id" : 1,
            "amount" : 1
        },
        {
            "id": 2,
            "amount": 1
        }
    ] 
});

db = db.getSiblingDB('items');
db.items.insertMany([
    {
        "item_id": 1,
        "stock": 5,
        "reservation" :
        [
            {
                "nr_order" : 100,
                "amount" : 1
            }
        ]
    },
    {
        "item_id": 2,
        "stock": 4,
        "reservation" :
        [
            {
                "nr_order" : 100,
                "amount" : 1
            }
        ]
    },
    {
        "item_id": 3,
        "stock": 6,
        "reservation" : []
    },
    {
        "item_id": 4,
        "stock": 8,
        "reservation" : []
    },
]);
