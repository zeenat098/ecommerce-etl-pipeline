import requests

def extract_products():
    url = "https://fakestoreapi.com/products"
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    return response.json()

def extract_users():
    url = "https://fakestoreapi.com/users"
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    return response.json()

def extract_orders():
    url = "https://fakestoreapi.com/carts"
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    return response.json()

if __name__ == "__main__":
    products = extract_products()
    users = extract_users()
    orders = extract_orders()
    print(f"Products: {len(products)}")
    print(f"Users:    {len(users)}")
    print(f"Orders:   {len(orders)}")