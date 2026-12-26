<p align="center"><img src="assets/banner.svg" alt="Smart Print Shop" width="100%"></p>



<p align="center">

<img src="https://img.shields.io/badge/Oracle-APEX-F80000?style=for-the-badge\&logo=oracle\&logoColor=white" alt="Oracle APEX">

<img src="https://img.shields.io/badge/PL%2FSQL-Backend-4f46e5?style=for-the-badge" alt="PL/SQL">

<img src="https://img.shields.io/badge/JavaScript-UI-F7DF1E?style=for-the-badge\&logo=javascript\&logoColor=black" alt="JavaScript">

</p>



<p align="center"><b>Upload → Pay → Get Token → Collect.</b> A print shop management system.</p>



\## ✨ Features



| 🧑 Customer | 🏪 Shop owner |

|---|---|

| 📤 Upload PDF, DOCX, JPG, PNG | 📊 Income and profit dashboard |

| 💳 Pay by UPI or at the shop | ₹ Manage print rates |

| 🎫 Token number and live queue | 📄 Low-stock paper alerts |

| 🧾 Printable receipt | 💰 Expense tracking |

| 🏛️ Browse shop services | ⚙️ Shop settings |



\## 🔄 How it works



```mermaid

flowchart LR

&#x20;   A\[📤 Upload] --> B\[💳 Payment] --> C\[🎫 Token] --> D\[🖨️ Print] --> E\[✅ Collect]

```



\## 📸 Screenshots



<p align="center">

<img src="screenshots/Screenshot%202026-12-26%20191710.png" width="49%" alt="Screenshot 1">

<img src="screenshots/Screenshot%202026-12-26%20191910.png" width="49%" alt="Screenshot 2">

<img src="screenshots/Screenshot%202026-12-26%20192008.png" width="49%" alt="Screenshot 3">

<img src="screenshots/Screenshot%202026-12-26%20195201.png" width="49%" alt="Screenshot 4">

</p>



\## 📁 Project structure



| Folder | Contents |

|---|---|

| `application/` | Oracle APEX application export |

| `database/` | Table scripts and `ps\_auth` package |

| `screenshots/` | Application screenshots |



\## 🚀 Setup



1\. Run the table scripts in `database/`, then `ps\_auth.sql`.

2\. Import the file from `application/` in APEX App Builder.

3\. In \*\*IS Shop Admin\*\*, replace `owner@example.com` with your admin username.

4\. Add your own shop, rates, paper stock, admin, settings and services data.



\## 🛣️ Roadmap



\- Connect new shop registration with the main tables

\- Filter all pages by shop

\- Add sample data scripts

