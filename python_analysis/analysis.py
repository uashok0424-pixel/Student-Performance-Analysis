import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Ashok@4358",
    database="student_analysis"
)

query = "SELECT * FROM students"
data = pd.read_sql(query, conn)

print(data)

plt.bar(data["name"], data["total"])
plt.title("Student Performance Analysis")
plt.xlabel("Student Name")
plt.ylabel("Total Marks")
plt.show()

conn.close()