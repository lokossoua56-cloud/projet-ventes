import csv, html

def graphique(titre, fichier, etiquette):
    lignes = list(csv.DictReader(open(fichier, encoding="utf-8")))
    maxi = max(float(l["ca"]) for l in lignes)
    s = f"<h2>{titre}</h2>"
    for l in lignes:
        ca = float(l["ca"])
        montant = f"{ca:,.0f}".replace(",", " ")
        s += f"<p>{html.escape(l[etiquette])} : <b>{montant} £</b></p><div style='width:{100*ca/maxi:.1f}%'></div>"
    return s

page = """<!DOCTYPE html><html lang="fr"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Analyse des ventes</title>
<style>body{font-family:sans-serif;margin:16px;background:#fff;color:#111}p{margin:10px 0 3px}div{height:12px;background:#2563eb}</style>
<h1>Analyse des ventes en ligne</h1>"""
page += graphique("Ventes par mois (décembre 2011 incomplet)", "mois.csv", "mois")
page += graphique("Top 10 des pays", "pays.csv", "pays")
page += graphique("Top 10 des produits", "produits.csv", "produit")
open("rapport.html", "w", encoding="utf-8").write(page)
print("Rapport créé")
