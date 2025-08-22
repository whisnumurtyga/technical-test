# 📊 User Behavior Analysis – Technical Test (Data Analyst)

## 📌 Project Overview
Proyek ini dibuat untuk memenuhi **Technical Test – Data Analyst** dengan tujuan menganalisis perilaku pengguna dalam bertransaksi menggunakan dataset publik.  

Deliverables meliputi:
- ✅ SQL scripts & query analysis  
- ✅ Dashboard (Looker Studio)  
- ✅ Presentation (PDF)  
- ✅ README (dokumen ini)  

---

## 📂 Repository Structure
```
├── query.sql                 # SQL script (DDL, DML, analisis query)
├── users_data.csv            # Dataset pengguna
├── cards_data.csv            # Dataset kartu
├── transactions_data.csv     # Dataset transaksi
├── presentation-file.pdf     # Presentasi hasil analisis
├── dashboard-link.txt        # Link Looker Studio Dashboard
└── README.md                 # Dokumentasi project
```

---

## ⚙️ Setup & Run

### 1. Upload CSV ke Database
Gunakan Python + SQLAlchemy / Pandas untuk memuat dataset ke MySQL/SQLite:

```python
import pandas as pd
from sqlalchemy import create_engine

# koneksi ke database (ubah sesuai konfigurasi)
engine = create_engine("mysql+pymysql://root:password@localhost/technical_test_v1")

# load dataset
users = pd.read_csv("users_data.csv")
cards = pd.read_csv("cards_data.csv")
transactions = pd.read_csv("transactions_data.csv")

def save_to_sql(df, name):
    if df.shape[0] > 0:   # hanya simpan kalau ada row
        df.to_sql(name, engine, if_exists="replace", index=False)
        print(f"✅ Table '{name}' berhasil dimuat ({len(df)} rows).")
    else:
        print(f"⚠️ Table '{name}' kosong → skip.")

save_to_sql(users, "users")
save_to_sql(cards, "cards")
save_to_sql(transactions, "transactions")
```

---

### 2. Eksekusi Script SQL
Jalankan `query.sql` untuk membuat tabel hasil transformasi:

- **`tx_clean`** → cleaning transaksi (normalisasi amount, chip/swipe, error handling, tipe transaksi).  
- **`cards_dim`** → dimensi kartu (brand, type, credit limit, dark web).  
- **`users_dim`** → dimensi user (demografi, income, debt, credit score).  
- **`tx_abt`** → Analytical Base Table (gabungan transaksi + kartu + user).  

```sql
SOURCE query.sql;
```

---

### 3. Analisis Data
Contoh pertanyaan analisis yang dijawab di SQL:
- Jumlah **active users** per bulan  
- Distribusi **jumlah kartu per user**  
- Perbedaan **credit score pria vs wanita**  
- Proporsi **chip vs swipe**  
- **Error/chargeback rate**  
- Analisis **geo & time transaction**  

---

### 4. Visualisasi
- 📑 Laporan presentasi: [`presentation-file.pdf`](presentation-file.pdf)  
- 📊 Dashboard Looker Studio: [Klik di sini](https://lookerstudio.google.com/reporting/8359fda0-d220-4587-bd76-0c7f09599758/page/iQSVF)  

---

## 📈 Hasil & Insight Utama
- **User** → Pertumbuhan aktif stagnan sejak 2015 (~1.200 user).  
- **Card** → Debit mendominasi (58%), kredit masih rendah (33%) → peluang ekspansi.  
- **Transaction** → Nilai & volume stabil di level tinggi, error rendah tapi didominasi saldo tidak cukup.  
- **Geo-Time** → Online channel dominan, puncak transaksi pagi–siang & akhir bulan.  
- **Anomali** → 29 Feb terjadi anomali (active user drop <20, nilai transaksi aneh tinggi).  

---

## 📬 Submission
Semua deliverables (SQL, README, presentasi, dashboard) disubmit melalui GitHub link sesuai instruksi technical test.  

**Author:** Whisnumurty G. A  
- [GitHub](https://github.com/whisnumurtyga)  
- [Portfolio](https://www.datascienceportfol.io/whisnumurtyga)  
- [LinkedIn](https://www.linkedin.com/in/whisnumurtyga/)  
