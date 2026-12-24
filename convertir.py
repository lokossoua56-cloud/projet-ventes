import csv, openpyxl
wb = openpyxl.load_workbook("Online Retail.xlsx", read_only=True)
n = 0
with open("retail.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    for row in wb.active.iter_rows(values_only=True):
        w.writerow([int(v) if isinstance(v, float) and v.is_integer() else v for v in row])
        n += 1
print(n - 1, "lignes converties")
