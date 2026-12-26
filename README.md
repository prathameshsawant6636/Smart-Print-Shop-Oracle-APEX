# Smart Print Shop

A print shop management application built with **Oracle APEX** and **Oracle Database**. Customers upload a file, choose print options and get a token number. The shop owner manages orders, rates, paper stock and expenses.

## Features

**Customer**
- Upload PDF, DOCX, JPG or PNG files and see the price
- Pay by UPI or at the shop
- Check order status and queue position using a token number
- Print an order receipt
- Browse government and online services offered by the shop

**Shop owner**
- Admin dashboard with orders, income, expenses and profit
- Manage print rates and expenses
- Track paper stock with low-stock alerts
- Shop settings (such as UPI ID)

## Project structure

| Folder | Contents |
|---|---|
| `application/` | Oracle APEX application export |
| `database/` | Table scripts and the `ps_auth` package |
| `screenshots/` | Application screenshots |

## Setup

1. Run the table scripts in `database/` in your Oracle schema (parent tables first).
2. Run `database/ps_auth.sql`.
3. Import the SQL file from `application/` in APEX App Builder.
4. In the authorization scheme **IS Shop Admin**, replace `owner@example.com` with your admin username.
5. Add your own starting data:
   - `shops`: an `ACTIVE` shop with shop code `smartprint` and your username in uppercase as owner
   - `print_rates`: rates for A4 and A3, `BW` and `COLOR`
   - `paper_stock`: A4 and A3 stock
   - `app_admins`: your username with role `OWNER`
   - `shop_settings`: `UPI_ID`
   - `gov_services`: the services you offer

## Known limitations

- Registration writes to `ps_shops` and `ps_rates`, while the application pages use `shops` and `print_rates`. A newly registered shop is therefore not fully connected yet.
- Some pages and reports are not yet filtered by shop, so the application is best used for a single shop.
- The export and table scripts do not include sample data.
