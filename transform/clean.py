import pandas as pd

def transform_products(raw):
    df = pd.DataFrame(raw)
    df = df.rename(columns={"id": "product_id"})
    df["category"] = df["category"].str.strip().str.lower()
    df["price"] = df["price"].astype(float).round(2)
    df["title"] = df["title"].str.strip()
    df = df[["product_id", "title", "price", "category", "description"]]
    return df

def transform_users(raw):
    df = pd.DataFrame(raw)
    df = df.rename(columns={"id": "user_id"})
    df["name"] = df["name"].apply(
        lambda x: f"{x['firstname']} {x['lastname']}"
    )
    df["city"] = df["address"].apply(lambda x: x["city"])
    df["email"] = df["email"].str.strip().str.lower()
    df = df[["user_id", "name", "email", "city"]]
    return df

def transform_orders(raw):
    rows = []
    for cart in raw:
        for item in cart["products"]:
            rows.append({
                "order_id":   cart["id"],
                "user_id":    cart["userId"],
                "order_date": cart["date"][:10],
                "product_id": item["productId"],
                "quantity":   item["quantity"]
            })
    df = pd.DataFrame(rows)
    df["order_date"] = pd.to_datetime(df["order_date"])
    return df

if __name__ == "__main__":
    from extract.api_extract import extract_products, extract_users, extract_orders
    print(transform_products(extract_products()).head())
    print(transform_users(extract_users()).head())
    print(transform_orders(extract_orders()).head())