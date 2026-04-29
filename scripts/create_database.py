import sqlite3
import pandas as pd
from pathlib import Path

# Define a pasta principal do projeto
BASE_DIR = Path(__file__).resolve().parent.parent

# Define o caminho do arquivo CSV
csv_path = BASE_DIR / "data" / "WineDataset.csv"

# Define onde o banco de dados será criado
db_path = BASE_DIR / "database" / "wine_market.db"

# Lê o arquivo CSV
df = pd.read_csv(csv_path)

# Extrai apenas o valor numérico do preço
df["price_numeric"] = (
    df["Price"]
    .astype(str)
    .str.extract(r'(\d+\.\d+)')[0]
    .astype(float)
)

# Renomeia as colunas para nomes mais fáceis de usar no SQL
df = df.rename(columns={
    "Title": "title",
    "Description": "description",
    "Price": "price",
    "Capacity": "capacity",
    "Grape": "grape",
    "Secondary Grape Varieties": "secondary_grape_varieties",
    "Closure": "closure",
    "Country": "country",
    "Unit": "unit",
    "Characteristics": "characteristics",
    "Per bottle / case / each": "price_unit",
    "Type": "type",
    "ABV": "abv",
    "Region": "region",
    "Style": "style",
    "Vintage": "vintage",
    "Appellation": "appellation"
})

# Cria uma conexão com o banco de dados
connection = sqlite3.connect(db_path)

# Cria uma tabela chamada wines dentro do banco
df.to_sql("wines", connection, if_exists="replace", index=False)

# Fecha a conexão com o banco
connection.close()

print("Banco de dados criado com sucesso.")
print(f"Arquivo criado em: {db_path}")
print(f"Total de linhas importadas: {len(df)}")
print(f"Total de colunas importadas: {len(df.columns)}")