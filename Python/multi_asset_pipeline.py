import yfinance as yf
import pandas as pd

tickers = ["MSFT", "NVDA", "TSLA", "AMZN", "JPM"]

data = yf.download(
    tickers,
    start="2023-01-01",
    end="2023-12-31",
    group_by="ticker"
)

all_data = []

for ticker in tickers:
    df = data[ticker].copy()
    df["Ticker"] = ticker
    df["Date"] = df.index
    all_data.append(df)

final_df = pd.concat(all_data)

final_df.reset_index(drop=True, inplace=True)

final_df.columns = [
    "Open",
    "High",
    "Low",
    "Close",
    "Adj Close",
    "Volume",
    "Ticker",
    "Date"
]

final_df.to_csv("multi_asset_stock_data.csv", index=False)

print(final_df.head())
print("CSV zapisany poprawnie.")