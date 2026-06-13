import mysql.connector

conn = mysql.connector.connect(
     host ="localhost",
     user ="root",
     password="12345678t",
     database="inventory_db"
)

cursor = conn.cursor()
cursor.execute("SELECT * FROM Product")

for row in cursor.fetchall():
    print(row)
   



cursor.execute("SELECT Product_name, Product_quantity FROM Product WHERE Product_quantity<10")
rows = cursor.fetchall() #returns list of rows

print("\n ==LOW STOCK REPORT ==")
if rows: 
    print("Products that need restocking:\n")
    for Product_name, Product_quantity in rows:
          print(f"Product:{Product_name} | Quantity Left: {Product_quantity}")
else: print("All products have sufficient stock") 

conn.close() 