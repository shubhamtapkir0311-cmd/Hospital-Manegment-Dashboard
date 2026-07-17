import pandas as pd

df = pd.read_csv("C:/Users/SHUBHAM/OneDrive/Desktop/CareMetrics_Project/dataset/patients.csv")

print(df.head())

df.drop_duplicates(inplace=True)

df.dropna(inplace=True)

print(df.info())
