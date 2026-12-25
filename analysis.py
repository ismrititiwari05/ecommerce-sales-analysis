import pandas as pd
import matplotlib.pyplot as plt

# Load data
df = pd.read_csv("sales_data.csv")

# Clean data
df = df.dropna()
df["order_date"] = pd.to_datetime(df["order_date"])
df["month"] = df["order_date"].dt.month

# Basic KPIs
print("Total Orders:", len(df))
print("Total Revenue:", df["amount"].sum())
print("Average Order Value:", round(df["amount"].mean(), 2))
print("Unique Customers:", df["customer_id"].nunique())

# Revenue by category
category_sales = df.groupby("category")["amount"].sum().sort_values(ascending=False)
print("\nRevenue by Category:\n", category_sales)

# Monthly revenue trend
monthly_sales = df.groupby("month")["amount"].sum()
print("\nMonthly Revenue:\n", monthly_sales)

# Top 5 products
top_products = df.groupby("product_name")["amount"].sum().nlargest(5)
print("\nTop 5 Products:\n", top_products)

# Repeat customers
repeat = df.groupby("customer_id").size()
print("\nRepeat Customers:", (repeat > 1).sum())

# Charts
category_sales.plot(kind="bar", title="Revenue by Category")
plt.ylabel("Revenue")
plt.tight_layout()
plt.savefig("category_revenue.png")
plt.show()

monthly_sales.plot(kind="line", marker="o", title="Monthly Revenue Trend")
plt.ylabel("Revenue")
plt.tight_layout()
plt.savefig("monthly_revenue.png")
plt.show()
