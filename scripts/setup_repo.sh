#!/usr/bin/env bash
set -uo pipefail

mkdir -p \
  00-admin \
  01-cadres-de-reference/{national,regional} \
  02-examen-regional/01-francais/{sujets,corriges,notes} \
  02-examen-regional/02-langue-arabe/{sujets,corriges,notes} \
  02-examen-regional/03-education-islamique/{sujets,corriges,notes} \
  02-examen-regional/04-histoire-geographie/{sujets,corriges,notes} \
  02-examen-regional/05-education-physique \
  03-examen-national/01-egs/{sujets,corriges,synthese-argumentee,statistiques-moindres-carres} \
  03-examen-national/02-comptabilite/{sujets,corriges,simili,fiches} \
  03-examen-national/03-mathematiques/{sujets,corriges,fiches} \
  03-examen-national/04-eoae/{sujets,corriges,simili,fiches} \
  03-examen-national/05-philosophie/{sujets,corriges,fiches} \
  03-examen-national/06-anglais/{sujets,corriges,fiches} \
  04-fiches-et-syntheses \
  05-tracking \
  scripts

# Remove 1ere Bac schooled Regional PDFs (not applicable to Bac Libre Francais & Education Islamique)
rm -f \
  02-examen-regional/01-francais/sujets/dakhla-2016-normale-sujet.pdf \
  02-examen-regional/01-francais/sujets/dakhla-2015-normale-sujet.pdf \
  02-examen-regional/01-francais/sujets/dakhla-2015-rattrapage-sujet.pdf \
  02-examen-regional/03-education-islamique/sujets/dakhla-2016-normale-sujet.pdf \
  02-examen-regional/03-education-islamique/sujets/dakhla-2015-normale-sujet.pdf

download_pdf() {
  local url="$1"
  local dest="$2"
  echo " -> Downloading $dest"
  if curl -fsSL -A "Mozilla/5.0" --max-time 30 "$url" -o "$dest"; then
    if ! head -c 4 "$dest" | grep -q "%PDF"; then
      rm -f "$dest"
    fi
  else
    rm -f "$dest"
  fi
}

# Official CNEE Cadres de Reference (2025 baseline)
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-egs-se.pdf" "01-cadres-de-reference/national/cdr-2025-egs-se.pdf"
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-eoae-se.pdf" "01-cadres-de-reference/national/cdr-2025-eoae-se.pdf"
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-maths-se-sgc.pdf" "01-cadres-de-reference/national/cdr-2025-maths-se-sgc.pdf"
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-philosophie.pdf" "01-cadres-de-reference/national/cdr-2025-philosophie.pdf"
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-anglais.pdf" "01-cadres-de-reference/national/cdr-2025-anglais.pdf"
download_pdf "https://www.wadifa-info.com/Content/docs/men/cdr-bac-2025-histoire-geo.pdf" "01-cadres-de-reference/regional/cdr-2025-histoire-geo-2bac-method-ref-only.pdf"

# Examen National (Unified 2eme Bac Papers — Identical for Bac Libre)
download_pdf "https://soutien-excel.com/wp-content/uploads/2026/11/%D9%85%D8%A7%D8%AF%D8%A9-%D8%A7%D9%84%D8%A7%D9%82%D8%AA%D8%B5%D8%A7%D8%AF-%D8%A7%D9%84%D8%B9%D8%A7%D9%85-%D9%88%D8%A7%D9%84%D8%A7%D8%AD%D8%B5%D8%A7%D8%A1-%D8%B4%D8%B9%D8%A8%D8%A9-%D8%A7%D9%84%D8%B9%D9%84%D9%88%D9%85-%D8%A7%D9%84%D8%A7%D9%95%D9%82%D8%AA%D8%B5%D8%A7%D8%AF%D9%8A%D8%A9.pdf" "03-examen-national/01-egs/sujets/2026-normale-sujet-sa52.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2026/11/2-bac-E%CC%81conomie-ge%CC%81ne%CC%81rale-et-statistiques-sujet-2026-ratt-Sciences-e%CC%81conomiques.pdf" "03-examen-national/01-egs/sujets/2026-rattrapage-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2026/03/examen-statistiques-2bac-eco-2023-session-rattrapage-sujet.pdf" "03-examen-national/01-egs/sujets/2023-rattrapage-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2023/05/examen-comptabilite-2bac-eco-2021-normale-sujet.pdf" "03-examen-national/02-comptabilite/sujets/2021-normale-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2023/05/examen-comptabilite-2bac-eco-2019-normale-corrige.pdf" "03-examen-national/02-comptabilite/corriges/2019-normale-corrige.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2026/05/examen-eoae-2bac-eco-2020-normale-sujet-1.pdf" "03-examen-national/04-eoae/sujets/2020-normale-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2026/05/examen-eoae-2bac-eco-2020-rattrapage-sujet.pdf" "03-examen-national/04-eoae/sujets/2020-rattrapage-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2023/05/examen-eoae-2bac-eco-2019-rattrapage-corrige.pdf" "03-examen-national/04-eoae/corriges/2019-rattrapage-corrige.pdf"
download_pdf "https://www.kezakoo.com/wp-content/uploads/2024/05/19052024-economie-suite-et-proba.pdf" "03-examen-national/03-mathematiques/sujets/2018-2019-suites-et-probabilites-pack.pdf"
download_pdf "https://www.kezakoo.com/wp-content/uploads/2024/06/02062024-economie-etude-des-fonction-et-integrale.pdf" "03-examen-national/03-mathematiques/sujets/2018-etude-fonctions-et-integrales-pack.pdf"

# Examen Regional — Bac Libre (2eme Bac Francais & Education Islamique; 1ere Bac Histoire-Geographie)
download_pdf "https://imtihane.com/wp-content/uploads/2026/11/imtihan-exam-3208.pdf" "02-examen-regional/01-francais/sujets/bac-libre-2bac-rabat-2015-sujet-et-corrige.pdf"
download_pdf "https://bac.elites.ac/cours/education-islamique/sourate-yassine-1-11/EA_Islamique_01_Sourate_Yassine.pdf?v=f1c3279ac7a4" "02-examen-regional/03-education-islamique/notes/01-sourate-yassine-1-11-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/education-islamique/tawhid-liberte/EA_Islamique_06_Tawhid_Liberte.pdf?v=0b866cfed536" "02-examen-regional/03-education-islamique/notes/06-tawhid-et-liberte-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/education-islamique/devoir-prophete/EA_Islamique_13_Devoir_Prophete.pdf?v=f5ff0b4a56f9" "02-examen-regional/03-education-islamique/notes/13-devoir-prophete-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/histoire/transformations-economiques-sociales/EA_Histoire_01_Transformations.pdf" "02-examen-regional/04-histoire-geographie/notes/01-transformations-economiques-1bac-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/histoire/maroc-pressions-reformes/EA_Histoire_04_Maroc_Pressions_Reformes.pdf" "02-examen-regional/04-histoire-geographie/notes/04-maroc-pressions-reformes-1bac-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/histoire/europe-crise-1929/EA_Histoire_05_Europe_1918_Crise_1929.pdf" "02-examen-regional/04-histoire-geographie/notes/05-europe-1918-crise-1929-1bac-bac-libre-2027.pdf"
download_pdf "https://bac.elites.ac/cours/histoire/seconde-guerre-mondiale/EA_Histoire_06_Seconde_Guerre_Mondiale.pdf" "02-examen-regional/04-histoire-geographie/notes/06-seconde-guerre-mondiale-1bac-bac-libre-2027.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2021/05/casa-2014-sujet-ratt-Science-ex-math-eco.pdf" "02-examen-regional/04-histoire-geographie/sujets/casa-2014-rattrapage-sujet.pdf"
download_pdf "https://soutien-excel.com/wp-content/uploads/2021/05/examens-1bac-laayoune-sakia-el-hamra-geo-2015-ennonce.pdf" "02-examen-regional/04-histoire-geographie/sujets/laayoune-2015-sujet.pdf"

find . -type d -empty -not -path '*/.git*' -exec touch {}/.gitkeep \;
echo "Setup complete."
