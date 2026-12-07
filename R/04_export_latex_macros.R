if (!exists("df_clean")) source("R/01_download_clean.R", encoding = "UTF-8")

# Détection automatique de la colonne période (Period, period, regime, etc.)
p_col <- grep("period|regime|covid", names(df_clean), ignore.case = TRUE, value = TRUE)[1]
df_clean$P_STD <- as.character(df_clean[[p_col]])

df_inf <- df_clean[!is.na(df_clean$FTR) & !is.na(df_clean$P_STD), ]
n_total <- format(nrow(df_inf), big.mark = "\\,")

pre  <- df_inf[grepl("1|pr[eé]", df_inf$P_STD, ignore.case = TRUE), ]
clos <- df_inf[grepl("2|huis|closed", df_inf$P_STD, ignore.case = TRUE), ]
post <- df_inf[grepl("3|post", df_inf$P_STD, ignore.case = TRUE), ]

fmt_pct <- function(x) gsub("\\.", ",", sprintf("%.1f", mean(x, na.rm = TRUE) * 100))
fmt_num <- function(x) gsub("\\.", ",", sprintf("%+.2f", mean(x, na.rm = TRUE)))

lines <- c(
  "% Fichier généré automatiquement par R/04_export_latex_macros.R",
  paste0("\\newcommand{\\TotalMatches}{", n_total, "}"),
  paste0("\\newcommand{\\NPre}{", format(nrow(pre), big.mark = "\\,"), "}"),
  paste0("\\newcommand{\\NClos}{", format(nrow(clos), big.mark = "\\,"), "}"),
  paste0("\\newcommand{\\NPost}{", format(nrow(post), big.mark = "\\,"), "}"),
  paste0("\\newcommand{\\HWPre}{", fmt_pct(pre$FTR == "H"), "}"),
  paste0("\\newcommand{\\HWClos}{", fmt_pct(clos$FTR == "H"), "}"),
  paste0("\\newcommand{\\HWPost}{", fmt_pct(post$FTR == "H"), "}"),
  paste0("\\newcommand{\\DRPre}{", fmt_pct(pre$FTR == "D"), "}"),
  paste0("\\newcommand{\\DRClos}{", fmt_pct(clos$FTR == "D"), "}"),
  paste0("\\newcommand{\\DRPost}{", fmt_pct(post$FTR == "D"), "}"),
  paste0("\\newcommand{\\AWPre}{", fmt_pct(pre$FTR == "A"), "}"),
  paste0("\\newcommand{\\AWClos}{", fmt_pct(clos$FTR == "A"), "}"),
  paste0("\\newcommand{\\AWPost}{", fmt_pct(post$FTR == "A"), "}"),
  paste0("\\newcommand{\\GDPre}{", fmt_num(pre$FTHG - pre$FTAG), "}"),
  paste0("\\newcommand{\\GDClos}{", fmt_num(clos$FTHG - clos$FTAG), "}"),
  paste0("\\newcommand{\\GDPost}{", fmt_num(post$FTHG - post$FTAG), "}"),
  paste0("\\newcommand{\\YDPre}{", fmt_num(pre$AY - pre$HY), "}"),
  paste0("\\newcommand{\\YDClos}{", fmt_num(clos$AY - clos$HY), "}"),
  paste0("\\newcommand{\\YDPost}{", fmt_num(post$AY - post$HY), "}")
)

writeLines(lines, "metrics.tex")
cat("Succès ! metrics.tex généré avec", nrow(df_inf), "matchs.\n")
