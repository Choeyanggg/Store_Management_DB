import pandas as pd
import os

os.makedirs("data",exist_ok=True)
sheets=pd.read_excel("C:/Users/Tenzin Choeyang D/OneDrive/Desktop/sql/Bookshop.xlsx",sheet_name=None)
for name, df in sheets.items():
    for col in df.select_dtypes(include="datetime").columns:
        df[col]=df[col].dt.strftime("%Y-%m-%d")
    clean=name.strip().replace(" ","_").lower()
    df.to_csv(f"data/{clean}.csv",index=False,na_rep="\\N",lineterminator="\n")
    print(clean,len(df))