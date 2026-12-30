---
layout: page
title: Algorithmic Trading Bot
description: A backtest engine designed to keep future data out, plus paper and live trading bots
importance: 13
category: Personal
---

| Period | Apr 2026 -                                                          |
| ------ | ------------------------------------------------------------------- |
| Tech   | Python, LightGBM, Optuna, CCXT, Parquet, Streamlit                  |
| Code   | [hyeonggwon/trading-bot](https://github.com/hyeonggwon/trading-bot) |

This is a trading bot for Upbit's Korean won (KRW) market. One repository covers everything from testing strategies on past data to paper trading, live trading and monitoring.

### Design priorities

- **Keeping future data out**: Buy and sell decisions only see candles that have already closed, and orders fill at the open of the next candle. Indicators are calculated over the whole period at once, so each new indicator needs a separate check that no future values leak in.
- **Separate test period**: By default, backtests and strategy scans are evaluated on the last 20% of the data. Rule-based and machine learning strategies can be compared over the same period.
- **Overfitting checks**: The engine supports walk-forward validation, which retrains and evaluates repeatedly while moving the time window.
- **Fast search**: It runs 1,152 backtests, covering 48 filter combinations across 8 coins and several candle intervals, in three to four minutes. Before I vectorized the code, this took about an hour and a half.
