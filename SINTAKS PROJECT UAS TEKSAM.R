------------------------------------------
# CODINGAN UJI VALIDITAS DAN RELIABILITAS
------------------------------------------
# Memanggil Packages
library(readxl)
library(psych)

# Import data
data <- read_excel("C:/Users/ASUS/OneDrive/Aplikasi/PROJECT UAS TEKSAM/DATA TEKSAM (PERTANYAAN).xlsx")
View(data)

# =========================
# UJI VALIDITAS 
# =========================

# pastikan semua numeric
data[] <- lapply(data, function(x) as.numeric(as.character(x)))

# buat total skor
data$total <- rowSums(data[,1:10], na.rm = TRUE)

# dataframe hasil
hasil_validitas <- data.frame(
  Item = character(),
  r_hitung = numeric(),
  p_value = numeric()
)

# loop uji validitas
for(i in 1:10){
  
  item <- data[[i]]  # lebih aman dari data[,i]
  
  total_koreksi <- data$total - item
  
  uji <- cor.test(item, total_koreksi, method = "pearson")
  
  hasil_validitas <- rbind(
    hasil_validitas,
    data.frame(
      Item = names(data)[i],
      r_hitung = round(uji$estimate, 3),
      p_value = round(uji$p.value, 4)
    )
  )
}

# r tabel
r_tabel <- 0.361

# keputusan
hasil_validitas$Keputusan <- ifelse(
  hasil_validitas$r_hitung > r_tabel,
  "Valid",
  "Tidak Valid"
)

print(hasil_validitas)

# Uji reliabilitas
hasil_alpha <- alpha(data[,1:10])

print(hasil_alpha)

hasil_alpha$total$raw_alpha

#=========================================================
# CODINGAN ANALISIS LANJUTAN
#=========================================================

library(readxl)
library(survey)

#=========================================================
# IMPORT DATA
#=========================================================

data <- read_excel("C:/Users/ASUS/OneDrive/Aplikasi/PROJECT UAS TEKSAM/DATA TEKSAM (CLUSTER DAN PERTANYAAN).xlsx")

#=========================================================
# ITEM PERTANYAAN
#=========================================================

item <- c("P1","P2","P3","P4","P5",
          "P6","P7","P8","P9","P10")

#=========================================================
# UBAH KE NUMERIC
#=========================================================

data[item] <- lapply(data[item],
                     function(x) as.numeric(as.character(x)))

#=========================================================
# HITUNG SKOR TOTAL
#=========================================================

data$TOTAL <- rowSums(data[item], na.rm = TRUE)

#=========================================================
# HITUNG RATA-RATA PEMANFAATAN AI
#=========================================================

data$Rata_AI <- rowMeans(data[item], na.rm = TRUE)

# Statistik deskriptif
mean(data$Rata_AI)

cat("Rata-rata Pemanfaatan AI =",
    round(mean(data$Rata_AI),2), "\n")

#=========================================
# CEK CLUSTER
#=========================================

table(data$Cluster)

#=========================================================
# INFORMASI SAMPLING
#=========================================================

# Tahap 1
M <- 6      # jumlah seluruh cluster
m <- 2      # cluster yang dipilih

# Tahap 2
NB24 <- 28
NB25 <- 31

nB24 <- 13
nB25 <- 17

#=========================================================
# HITUNG PELUANG TAHAP 1
#=========================================================

P1 <- m/M

#=========================================================
# HITUNG PELUANG TAHAP 2
#=========================================================

P2_B24 <- nB24/NB24

P2_B25 <- nB25/NB25

#=========================================================
# HITUNG PELUANG TOTAL
#=========================================================

Pi_B24 <- P1 * P2_B24

Pi_B25 <- P1 * P2_B25

cat("Peluang B24 =", Pi_B24,"\n")
cat("Peluang B25 =", Pi_B25,"\n")

#=========================================================
# HITUNG BOBOT DASAR
#=========================================================

Bobot_B24 <- 1/Pi_B24

Bobot_B25 <- 1/Pi_B25

cat("Bobot B24 =", Bobot_B24,"\n")
cat("Bobot B25 =", Bobot_B25,"\n")

#=========================================================
# MEMASUKKAN BOBOT KE DATA
#=========================================================

data$Bobot <- ifelse(data$Cluster=="B24",
                     Bobot_B24,
                     Bobot_B25)

#=========================================================
# RESPONSE RATE
#=========================================================

Target <- 30
Responden <- nrow(data)

ResponseRate <- Responden/Target

ResponseRate

#=========================================================
# BOBOT AKHIR
#=========================================================

data$Bobot_Akhir <- data$Bobot/ResponseRate

#=========================================================
# MENAMPILKAN HASIL PELUANG, BOBOT DASAR DAN BOBOT AKHIR
#=========================================================
hasil <- data.frame(
  
  Cluster = c("B24","B25"),
  
  Peluang = c(Pi_B24, Pi_B25),
  
  Bobot_Dasar = c(Bobot_B24, Bobot_B25),
  
  Bobot_Akhir = c(Bobot_B24/ResponseRate,
                  Bobot_B25/ResponseRate)
  
)

hasil

#=========================================================
# MEMBUAT DESAIN SURVEI
#=========================================================

design_cluster <- svydesign(
  id = ~Cluster,
  weights = ~Bobot_Akhir,
  data = data
)

print(hasil)
#=========================================================
# ESTIMASI RATA-RATA TERBOBOT
#=========================================================

mean_total <- svymean(~TOTAL,
                      design_cluster)

mean_total

#=========================================================
# STANDARD ERROR
#=========================================================

SE(mean_total)

#=========================================================
# CONFIDENCE INTERVAL 95%
#=========================================================

confint(mean_total)

#=========================================================
# RELATIVE STANDARD ERROR
#=========================================================

RSE <- (SE(mean_total)/coef(mean_total))*100

RSE

cat("Nilai RSE =", round(RSE,2), "%\n")

if(RSE < 25){
  cat("Keputusan : Estimasi Layak (RSE < 25%)")
}else{
  cat("Keputusan : Estimasi Kurang Layak (RSE ≥ 25%)")
}

#=========================================================
# DESIGN EFFECT
#=========================================================

svymean(~TOTAL,
        design_cluster,
        deff=TRUE)

#=========================================================
# RATA-RATA PER CLUSTER
#=========================================================

svyby(~TOTAL,
      ~Cluster,
      design_cluster,
      svymean)

#=========================================================
# STATISTIK DESKRIPTIF
#=========================================================

summary(data$TOTAL)

mean(data$TOTAL)

sd(data$TOTAL)

min(data$TOTAL)

max(data$TOTAL)

#=========================================================
# ESTIMASI TINGAT PEMANFAATAN AI
#=========================================================

data$Kategori <- cut(
  data$TOTAL,
  breaks = c(10, 26, 38, 50),
  labels = c("Rendah","Sedang","Tinggi"),
  include.lowest = TRUE
)

design_cluster <- svydesign(
  id = ~Cluster,
  weights = ~Bobot_Akhir,
  data = data
)

table(data$Kategori)

svytable(~Kategori, design_cluster)

prop.table(svytable(~Kategori, design_cluster))

#=========================================================
# VISUALISASI DATA
#=========================================================
#=========================================================
# VISUALISASI 1
# HISTOGRAM TINGKAT PEMANFAATAN AI
#=========================================================

hist(data$TOTAL,
     main = "Histogram Tingkat Pemanfaatan AI",
     xlab = "Skor TOTAL Pemanfaatan AI",
     ylab = "Frekuensi",
     col = "lightblue",
     border = "white")
#=========================================================
# VISUALISASI 2
# KATEGORI PEMANFAATAN AI (BOBOT SURVEY)
#=========================================================
design_cluster <- svydesign(
  id = ~Cluster,
  weights = ~Bobot_Akhir,
  data = data
)

kategori_df <- as.data.frame(svytable(~Kategori, design_cluster))
colnames(kategori_df) <- c("Kategori", "Frekuensi")

# plot
ggplot(kategori_df, aes(x = Kategori, y = Frekuensi)) +
  geom_bar(stat = "identity",
           fill = "steelblue",
           color = "black") +
  labs(title = "Kategori Tingkat Pemanfaatan AI",
       x = "Kategori",
       y = "Frekuensi") +
  theme_minimal()
