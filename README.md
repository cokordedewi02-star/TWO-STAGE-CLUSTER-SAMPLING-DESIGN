# TWO-STAGE-CLUSTER-SAMPLING-DESIGN
# ESTIMASI TINGKAT PEMANFAATAN  ARTIFICIAL  INTELLIGENCE (AI) DALAM MENDUKUNG PEMBELAJARAN MAHASISWA PROGRAM STUDI STATISTIKA MENGGUNAKAN TWO-STAGE CLUSTER SAMPLING DESIGN
## Deskripsi Proyek
Repository ini memuat seluruh tahapan penelitian mengenai tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung pembelajaran mahasiswa Program Studi Statistika dengan menerapkan metode Two-Stage Cluster Sampling sebagai teknik pengambilan sampel. Penelitian dilakukan berdasarkan data hasil penyebaran kuesioner untuk memperoleh gambaran mengenai tingkat pemanfaatan AI oleh mahasiswa serta menghasilkan estimasi yang dapat mewakili populasi. Proses analisis dilakukan menggunakan bahasa pemrograman R, dimulai dari pengolahan dan pemeriksaan kualitas data (data cleaning), pembentukan variabel penelitian, pengujian validitas dan reliabilitas instrumen, analisis statistika deskriptif, visualisasi data, perhitungan peluang pemilihan sampel, bobot dasar (base weight), bobot akhir (final weight), hingga analisis survei melalui estimasi Weighted Mean, Standard Error (SE), Confidence Interval (CI), Design Effect (DEFF), dan Relative Standard Error (RSE). Repository ini disusun sebagai dokumentasi penelitian yang terstruktur sehingga setiap tahapan analisis dapat dipelajari, direplikasi, dan dijadikan referensi dalam penerapan metode survei menggunakan Two-Stage Cluster Sampling, khususnya pada penelitian yang bertujuan mengestimasi tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung proses pembelajaran di lingkungan perguruan tinggi.
## Latar Belakang
Perkembangan Artificial Intelligence (AI) telah membawa perubahan dalam berbagai bidang, termasuk pendidikan. Berbagai aplikasi berbasis AI, seperti ChatGPT, Gemini, dan Microsoft Copilot, semakin banyak dimanfaatkan oleh mahasiswa sebagai pendukung proses pembelajaran. AI mampu membantu memperoleh informasi secara cepat, memahami materi perkuliahan, serta mendukung penyelesaian berbagai tugas akademik. Bagi mahasiswa Program Studi Statistika, pemanfaatan AI menjadi semakin penting karena proses pembelajaran banyak melibatkan analisis data, pemodelan statistik, serta penggunaan perangkat lunak seperti R, Python, dan SPSS. AI dapat membantu mahasiswa memahami materi yang sulit, mempelajari syntax pemrograman, mencari referensi, hingga menginterpretasikan hasil analisis data sehingga proses belajar menjadi lebih efektif dan efisien. Meskipun penggunaan AI semakin meningkat, tingkat pemanfaatannya dalam mendukung pembelajaran mahasiswa Program Studi Statistika belum diketahui secara pasti. Oleh karena itu, diperlukan penelitian untuk memperoleh gambaran mengenai tingkat pemanfaatan AI berdasarkan data yang diperoleh dari mahasiswa. Berdasarkan uraian tersebut, penelitian ini dilakukan dengan judul **Estimasi Tingkat Pemanfaatan Artificial Intelligence (AI) dalam Mendukung Pembelajaran Mahasiswa Program Studi Statistika Menggunakan Two-Stage Cluster Sampling Design**.
## Tujuan Penelitian
- Menguji validitas instrumen penelitian yang digunakan untuk mengukur tingkat pemanfaatan 
  Artificial Intelligence (AI) dalam mendukung pembelajaran mahasiswa Program Studi Statistika.
- Menguji reliabilitas instrumen penelitian menggunakan koefisien Cronbach's Alpha.
- Mengestimasi rata-rata tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung   
  pembelajaran mahasiswa Program Studi Statistika menggunakan desain Cluster Sampling Dua Tahap.
- Mendeskripsikan distribusi mahasiswa berdasarkan kategori tingkat pemanfaatan Artificial       
  Intelligence (AI), yaitu kategori rendah, sedang, dan tinggi.
- Mengevaluasi kualitas hasil estimasi berdasarkan nilai Standard Error (SE), Confidence Interval 
  (CI), Relative Standard Error (RSE), dan Design Effect (Deff).
## Metodologi Penelitian
Penelitian ini merupakan penelitian kuantitatif deskriptif dengan pendekatan survei yang bertujuan untuk mengestimasi tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung pembelajaran mahasiswa Program Studi Statistika. Populasi dalam penelitian ini adalah seluruh mahasiswa Program Studi Statistika yang terdiri dari enam kelas, yaitu A23, B23, A24, B24, A25, dan B25, yang masing-masing diperlakukan sebagai cluster. Teknik pengambilan sampel menggunakan Cluster Sampling Dua Tahap (Two-Stage Cluster Sampling), di mana pada tahap pertama dipilih dua cluster secara acak sederhana dari enam kelas tersebut, yaitu B24 dan B25. Pada tahap kedua, seluruh mahasiswa dari kedua cluster terpilih dijadikan kerangka sampel sebanyak 59 mahasiswa, kemudian dipilih secara acak sederhana menggunakan fungsi RAND() di Microsoft Excel sehingga diperoleh 30 responden, yang terdiri dari 13 mahasiswa B24 dan 17 mahasiswa B25. Data dikumpulkan menggunakan kuesioner skala Likert lima tingkat dengan 10 pernyataan yang mengukur tingkat pemanfaatan AI dalam pembelajaran. Variabel penelitian adalah tingkat pemanfaatan AI yang diukur dari total skor kuesioner dengan rentang 10–50 dan dikategorikan menjadi rendah, sedang, dan tinggi. Data yang digunakan merupakan data primer yang diperoleh melalui Google Forms. Analisis data dilakukan menggunakan R, meliputi uji validitas Pearson, uji reliabilitas Cronbach’s Alpha, data cleaning, perhitungan bobot sampel, serta analisis survei untuk mengestimasi rata-rata, proporsi kategori, serta ukuran kualitas estimasi berupa SE, CI 95%, RSE, dan Deff. Hasil analisis disajikan dalam bentuk tabel, grafik, dan interpretasi.
## Populasi Penelitian 
Populasi dalam penelitian ini adalah seluruh mahasiswa Program Studi Statistika yang terbagi ke dalam enam kelas, yaitu:
| No | Cluster (Kelas) |
|----|-----------------|
| 1  | A Angkatan 2023 |
| 2  | B Angkatan 2023 |
| 3  | A Angkatan 2024 |
| 4  | B Angkatan 2024 |
| 5  | A Angkatan 2025 |
| 6  | B Angkatan 2025 |
## Teknik Pengambilan Sampel
Penelitian ini menggunakan Cluster Sampling Dua Tahap (Two-Stage Cluster Sampling) yaitu teknik sampling yang dilakukan melalui dua tahap.
### Tahap 1. Pemilihan Cluster
Pada tahap pertama, dilakukan pemilihan cluster terhadap enam kelas yang ada. Berdasarkan hasil pengacakan diperoleh dua cluster terpilih, yaitu kelas B Angkatan 2024 dan kelas B Angkatan 2025.
| No | Cluster Terpilih |
|----|------------------|
| 1  | B Angkatan 2024  |
| 2  | B Angkatan 2025  |
### Tahap 2. Pemilihan Responden
Pada tahap kedua, seluruh mahasiswa dari kedua cluster terpilih diberikan nilai acak menggunakan fungsi **RAND()** pada Microsoft Exel. Selanjutnya data diurutkan dari nilai acak terkecil hingga terbesar. Jumlah responden yang diambil dari setiap cluster dilakukan secara proporsional terhedap jumlah mahasiswa pada masing - masing cluster. Berdasarkan hasil pemilihan tersebut diperoleh sebagai berikut:
| Cluster | Populasi | Sampel |
|----------|-----------------:|---------:|
| B Angkatan 2024 | 28 | 13 |
| B Angkatan 2025 | 31 | 17 |
| **Total** | **59** | **30** |
## Alur Analisis
1. Import Data
2. Uji Validitas
3. Uji Reliabel
4. Pembobotan Sampel
5. Analisis Kualitas Estimasi
6. Hasil dan Pembahasan
7. Kesimpulan
## Tahapan Analisis Data
### 1. Import Data
Tahap ini bertujuan untuk mengimpor data hasil kuesioner ke dalam perangkat lunak R, mengubah tipe data setiap item menjadi numerik, serta menghitung skor total pemanfaatan Artificial Intelligence (AI) sebagai dasar dalam proses analisis selanjutnya.
### Sintaks
```r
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
```
### Keterangan
- `library(readxl)` digunakan untuk memanggil package readxl agar data Excel dapat dibaca ke dalam R.
- `read_excel()` digunakan untuk mengimpor data hasil kuesioner.
- `item` digunakan untuk mendefinisikan sepuluh variabel pertanyaan (P1–P10) yang dianalisis.
- `lapply()` digunakan untuk mengubah seluruh item pertanyaan menjadi tipe data numerik sehingga dapat diolah secara statistik.
- `rowSums()` digunakan untuk menghitung skor total setiap responden berdasarkan penjumlahan skor seluruh item.
### 2. Uji Validitas
Tahap ini bertujuan untuk mengetahui apakah setiap butir pernyataan pada kuesioner mampu mengukur variabel tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung pembelajaran mahasiswa. Uji validitas dilakukan menggunakan korelasi Pearson Product Moment antara skor setiap item dengan skor total.
### Sintaks
```r
library(psych)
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
```
### Keterangan
- `cor.test()` digunakan untuk menghitung korelasi antara setiap item dengan skor total.
- `r_hitung` merupakan nilai koefisien korelasi Pearson.
- `p_value` digunakan untuk menguji signifikansi korelasi.
- Item dinyatakan valid apabila nilai p-value < 0,05.
### 3. Uji Reliabilitas
Tahap ini bertujuan untuk mengetahui tingkat konsistensi instrumen penelitian dalam mengukur tingkat pemanfaatan Artificial Intelligence (AI). Uji reliabilitas dilakukan menggunakan koefisien Cronbach's Alpha.
### Sintaks
```r
library(psych)
# Uji reliabilitas
hasil_alpha <- alpha(data[,1:10])

print(hasil_alpha)

hasil_alpha$total$raw_alpha
```
### Keterangan
- `alpha()` digunakan untuk menghitung nilai Cronbach's Alpha.
- Nilai Cronbach's Alpha ≥ 0,70 menunjukkan bahwa instrumen memiliki reliabilitas yang baik.
- Semakin mendekati nilai 1, maka tingkat konsistensi instrumen semakin tinggi.
### 4. Perhitungan Pemilihan Peluangg Sampel
Tahap ini bertujuan untuk menghitung peluang setiap responden terpilih menjadi sampel berdasarkan desain Cluster Sampling Dua Tahap. Peluang pemilihan diperoleh dari hasil perkalian peluang pemilihan cluster pada tahap pertama dan peluang pemilihan individu pada tahap kedua.
### Sintaks
```r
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
```
### Keterangan
- `P1` merupakan peluang terpilihnya cluster pada tahap pertama.
- `P2_B24` dan `P2_B25` merupakan peluang terpilihnya mahasiswa pada tahap kedua.
- `Pi_B24 dan Pi_B25` merupakan peluang total setiap responden terpilih sebagai sampel.
### 5. Perhitungan Bobot Sampling
Tahap ini bertujuan untuk menghitung bobot sampling (sampling weight) yang digunakan dalam proses estimasi sehingga setiap responden dapat mewakili jumlah anggota populasi sesuai dengan peluang pemilihannya.
### Sintaks
```r
#=========================================================
# HITUNG BOBOT DASAR
#=========================================================

Bobot_B24 <- 1/Pi_B24

Bobot_B25 <- 1/Pi_B25

cat("Bobot B24 =", Bobot_B24,"\n")
cat("Bobot B25 =", Bobot_B25,"\n")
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
```
### Keterangan
- `Pi_B24` dan `Pi_B25` menyatakan peluang pemilihan pada cluster B24 dan B25.
- `Bobot_B24` dan `Bobot_B25` menyatakan bobot dasar masing-masing cluster.
- `ResponseRate` menyatakan tingkat respons (nr / n).
- `Bobot_Akhir` menyatakan bobot akhir setelah koreksi response rate.
### 6. Pembuatan Desain Survey
Tahap ini bertujuan untuk membentuk desain survei berdasarkan metode Cluster Sampling Dua Tahap, dengan mempertimbangkan struktur cluster (kelas) dan pembobotan sampel. Desain ini digunakan untuk menghasilkan estimasi yang representatif terhadap populasi.
### Sintaks
```r
#=========================================================
# MEMBUAT DESAIN SURVEI
#=========================================================

design_cluster <- svydesign(
  id = ~Cluster,
  weights = ~Bobot_Akhir,
  data = data
)

print(hasil)
```
### Keterangan
- `svydesign()` digunakan untuk membentuk desain survei berbasis sampling kompleks.
- `id = ~Cluster` menunjukkan bahwa pengelompokan sampel berdasarkan kelas (cluster).
- `weights = ~Bobot_Akhir` digunakan untuk memberikan bobot pada setiap responden sesuai peluang pemilihan.
- `data = data` menunjukkan dataset yang digunakan dalam analisis.
### 7. Estimasi Rata - rata Tingkat Pemanfaatan
Tahap ini bertujuan untuk mengestimasi rata-rata tingkat pemanfaatan Artificial Intelligence (AI) dalam mendukung pembelajaran mahasiswa dengan mempertimbangkan desain sampling yang telah dibentuk.
### Sintaks
```r
#=========================================================
# ESTIMASI RATA-RATA TERBOBOT
#=========================================================

mean_total <- svymean(~TOTAL,
                      design_cluster)

mean_total
```
### Keterangan
- `svymean()` digunakan untuk menghitung rata-rata berbobot dari variabel penelitian.
- `TOTAL` merupakan skor total pemanfaatan AI setiap responden.
- Hasil estimasi sudah mempertimbangkan desain cluster sampling dan bobot sampel.
### 8. Analisis Kualitas Estimasi
Tahap ini bertujuan untuk mengevaluasi kualitas hasil estimasi melalui beberapa ukuran statistik, yaitu Standard Error (SE), Confidence Interval (CI), Relative Standard Error (RSE), dan Design Effect (Deff).
### Sintaks
```r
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
```
### Keterangan
- `SE` menunjukkan tingkat ketidakpastian dari estimasi.
- `Confidence Interval (CI)` menunjukkan rentang nilai rata-rata populasi yang mungkin.
- `RSE` menunjukkan tingkat presisi relatif dari estimasi.
- `Deff` menunjukkan efisiensi desain sampling dibandingkan simple random sampling.
### 9. Estimasi Proporsi Kategori Pemanfaatan AI
Tahap ini bertujuan untuk mengestimasi proporsi mahasiswa berdasarkan kategori tingkat pemanfaatan Artificial Intelligence (AI), yaitu kategori rendah, sedang, dan tinggi.
### Sintaks
```r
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
```
### Keterangan
- `cut()` digunakan untuk mengelompokkan skor total menjadi kategori tingkat pemanfaatan AI.
- `svytable()` menghasilkan jumlah kategori berbobot berdasarkan desain sampling.
- `prop.table()` digunakan untuk menghitung proporsi setiap kategori dalam populasi.
### Visualisasi Data
Tahap ini bertujuan untuk menyajikan hasil analisis dalam bentuk grafik agar lebih mudah dipahami, baik untuk distribusi item pertanyaan maupun perbandingan antar cluster.
### Sintaks
```r
# HISTOGRAM TINGKAT PEMANFAATAN AI
hist(data$TOTAL,
     main = "Histogram Tingkat Pemanfaatan AI",
     xlab = "Skor TOTAL Pemanfaatan AI",
     ylab = "Frekuensi",
     col = "lightblue",
     border = "white")
```
### Keterangan
- `hist()` digunakan untuk membuat histogram distribusi skor total.
- `main` untuk memberikan judul grafik.
- `xlab` merupakan label sumbu X yang menunjukkan skor total pemanfaatan AI.
- `ylab` merupakan label sumbu Y yang menunjukkan jumlah responden.
- `col` digunakan untuk menentukan warna batang histogram.
- `border` digunakan untuk menentukan warna garis tepi batang.
## Hasil dan Pembahasan
### Deskripsi Data
Penelitian ini menggunakan data hasil penyebaran kuesioner kepada 30 mahasiswa Program Studi Statistika. Pengambilan sampel dilakukan menggunakan metode Two-Stage Cluster Sampling. Pada tahap pertama dipilih dua cluster, yaitu kelas B Angkatan 2024 dan B Angkatan 2025. Selanjutnya, pada tahap kedua dipilih responden secara acak dari masing-masing cluster sehingga diperoleh 13 responden dari kelas B24 dan 17 responden dari kelas B25.
Instrumen penelitian terdiri atas 10 butir pertanyaan (P1–P10) yang digunakan untuk mengukur tingkat pemanfaatan Artificial Intelligence (AI) dalam pembelajaran mahasiswa menggunakan skala Likert 1–5.
| Cluster | Populasi | Sampel |
|----------|-----------------:|---------:|
| B Angkatan 2024 | 28 | 13 |
| B Angkatan 2025 | 31 | 17 |
| **Total** | **59** | **30** |
### Uji Validitas
Uji validitas dilakukan menggunakan Corrected Item-Total Correlation (r.drop). Suatu item dinyatakan valid apabila memiliki nilai r.drop > 0,30.
#### Tabel Hasil Uji Validitas
| Item | r_hitung | p_value | Keputusan |
|------|----------|---------|-----------|
| P1   | 0.605    | 0.0004  | Valid     |
| P2   | 0.586    | 0.0007  | Valid     |
| P3   | 0.822    | 0.0000  | Valid     |
| P4   | 0.588    | 0.0006  | Valid     |
| P5   | 0.723    | 0.0000  | Valid     |
| P6   | 0.722    | 0.0000  | Valid     |
| P7   | 0.666    | 0.0001  | Valid     |
| P8   | 0.655    | 0.0001  | Valid     |
| P9   | 0.477    | 0.0077  | Valid     |
| P10  | 0.466    | 0.0095  | Valid     |
### Interpretasi
Berdasarkan hasil uji validitas menggunakan korelasi Pearson Product Moment, seluruh item pernyataan (P1–P10) memiliki nilai r_hitung > 0,30 serta seluruh nilai p-value < 0,05. Hal ini menunjukkan bahwa seluruh item pernyataan dinyatakan valid, sehingga layak digunakan untuk mengukur variabel tingkat pemanfaatan Artificial Intelligence (AI) dalam pembelajaran mahasiswa.
### Uji Reliabilitas
Uji reliabilitas dilakukan menggunakan Cronbach’s Alpha.
#### Hasil Uji Reliabilitas 
| Indikator Uji        | Nilai   |
|----------------------|---------|
| Cronbach's Alpha     | 0.8877  |
### Interpretasi
Berdasarkan hasil uji reliabilitas menggunakan Cronbach’s Alpha, diperoleh nilai sebesar 0.8877. Nilai tersebut lebih besar dari batas minimum reliabilitas yaitu 0.70, sehingga dapat disimpulkan bahwa instrumen penelitian memiliki tingkat reliabilitas yang tinggi. Hal ini menunjukkan bahwa seluruh item pernyataan dalam kuesioner memiliki konsistensi internal yang baik dalam mengukur variabel yang sama, yaitu tingkat pemanfaatan Artificial Intelligence (AI) dalam pembelajaran mahasiswa Program Studi Statistika. Dengan demikian, instrumen yang digunakan dalam penelitian ini dapat dinyatakan reliabel dan layak digunakan untuk analisis lebih lanjut.
### Analisis Deskriptif
Skor total diperoleh dari seluruh jawaban responden pada 10 item pernyataan yang digunakan untuk merepresentasikan tingkat pemanfaatan AI secara keseluruhan.
#### Tabel Hasil Analisis Deskriptif
| Statistik | Nilai |
|----------|------:|
| Minimum  | 30 |
| Q1       | 36.25 |
| Median   | 40 |
| Mean     | 39.60 |
| Q3       | 43 |
| Maximum  | 50 |
| Standar Deviasi | 5.69 |
### Interpretasi
Berdasarkan hasil analisis statistik deskriptif, diperoleh bahwa skor pemanfaatan Artificial Intelligence (AI) memiliki nilai minimum sebesar 30 dan maksimum sebesar 50, dengan nilai rata-rata sebesar 39.60. Nilai median sebesar 40 menunjukkan bahwa setengah dari responden memiliki skor di atas dan di bawah nilai tersebut. Nilai standar deviasi sebesar 5.69 menunjukkan bahwa variasi data tergolong sedang, sehingga tingkat pemanfaatan AI antar mahasiswa tidak terlalu menyebar jauh dari rata-rata. Secara umum, hasil ini menunjukkan bahwa pemanfaatan AI oleh mahasiswa Program Studi Statistika berada pada kategori sedang hingga tinggi.
### Histogram Skor Tingkat Pemanfaatan Artificial Inteligence (AI)
Histogram dibawah menggambarkan distribusi skor total tingkat pemanfaatan 
![image](https://github.com/cokordedewi02-star/TWO-STAGE-CLUSTER-SAMPLING-DESIGN/blob/main/HISTROGRAM%20TINGKAT%20PEMANFAATAN%20AI.png?raw=true)
### Pembobotan Sampel
Perhitungan bobot dilakukan untuk mengoreksi perbedaan peluang pemilihan pada setiap cluster dalam desain Cluster Sampling Dua Tahap, sehingga setiap responden dapat mewakili populasi secara proporsional dalam analisis. Bobot ini digunakan agar hasil estimasi yang diperoleh lebih representatif terhadap kondisi populasi sebenarnya.
#### Hasil Perhitungan Peluang dan Bobot
| Cluster | Peluang  | Bobot Dasar | Bobot Akhir |
|---------|----------|-------------|-------------|
| B24     | 0.1548   | 6.4615      | 6.4615      |
| B25     | 0.1828   | 5.4706      | 5.4706      |
### Interpretasi
Berdasarkan hasil perhitungan, diperoleh bahwa peluang pemilihan pada cluster B24 sebesar 0.1548 dan B25 sebesar 0.1828. Nilai bobot dasar diperoleh dari kebalikan peluang pemilihan, sehingga cluster B24 memiliki bobot sebesar 6.4615, sedangkan cluster B25 memiliki bobot sebesar 5.4706. Nilai bobot ini menunjukkan bahwa responden dari cluster dengan peluang pemilihan yang lebih kecil akan memiliki bobot yang lebih besar dalam analisis. Pada hasil analisis, bobot akhir sama dengan bobot dasar karena tidak terdapat penyesuaian tambahan selain response rate. Secara keseluruhan, bobot ini digunakan untuk memastikan bahwa hasil estimasi lebih representatif terhadap populasi dalam desain cluster sampling dua tahap.
### Analisis Kualitas Evaluasi
Estimasi rata-rata tingkat pemanfaatan Artificial Intelligence (AI) dalam pembelajaran mahasiswa dilakukan menggunakan package survey di R dengan memperhatikan bobot setiap responden sesuai dengan desain Cluster Sampling Dua Tahap.
#### Hasil Estimasi Pemanfaatan AI
| Indikator | Nilai |
|----------|------:|
| Estimasi Rata-rata | 39.791 |
| Standard Error (SE) | 2.3153 |
| Confidence Interval 95% | 35.254 – 44.329 |
| Relative Standard Error (RSE) | 5.82% |
| Design Effect (Deff) | 5.9188 |
### Interpretasi
Berdasarkan hasil analisis, diperoleh estimasi rata-rata tingkat pemanfaatan Artificial Intelligence (AI) dalam pembelajaran mahasiswa sebesar 39.791. Nilai ini menunjukkan bahwa secara umum mahasiswa memiliki tingkat pemanfaatan AI yang cenderung sedang hingga tinggi dalam mendukung proses pembelajaran. Nilai Standard Error (SE) sebesar 2.3153 menunjukkan bahwa tingkat ketidakpastian estimasi relatif kecil, sehingga hasil estimasi cukup stabil. Selain itu, interval kepercayaan 95% berada pada rentang 35.254 hingga 44.329, yang mengindikasikan bahwa rata-rata pemanfaatan AI pada populasi mahasiswa diperkirakan berada dalam rentang tersebut. Nilai Relative Standard Error (RSE) sebesar 5.82% menunjukkan bahwa estimasi yang diperoleh tergolong sangat layak dan presisi tinggi karena berada jauh di bawah batas 25%. Sementara itu, nilai Design Effect (Deff) sebesar 5.9188 menunjukkan adanya pengaruh desain cluster sampling, yang menyebabkan variasi data lebih besar dibandingkan dengan metode simple random sampling. Secara keseluruhan, hasil ini menunjukkan bahwa estimasi yang diperoleh sudah cukup baik dan dapat digunakan untuk menggambarkan tingkat pemanfaatan AI mahasiswa secara representatif.
### Estimasi Proporsi Kategori Pemanfaatan AI
Estimasi kategori dilakukan untuk mengetahui proporsi mahasiswa berdasarkan tingkat pemanfaatan Artificial Intelligence (AI), yang dikelompokkan ke dalam kategori rendah, sedang, dan tinggi menggunakan desain Cluster Sampling Dua Tahap.
#### Tabel Distribusi Kategori Pemanfaatan AI
| Kategori | Frekuensi (Sampel) | Estimasi (Weighted) | Persentase Proporsi (%) |
|----------|--------------------|---------------------|----------------|
| Rendah   | 0                  | 0.00                | 0.00           |
| Sedang   | 12                 | 68.62               | 38.77          |
| Tinggi   | 18                 | 108.38              | 61.23          |
### Interpretasi
Berdasarkan Hasil analisis kategori pemanfaatan AI menunjukkan bahwa berdasarkan estimasi berbobot, tidak terdapat responden pada kategori rendah (0%). Sebagian responden berada pada kategori sedang dengan proporsi sebesar 38,77%, sedangkan mayoritas responden berada pada kategori tinggi yaitu sebesar 61,23%. Jika dibandingkan dengan hasil berdasarkan data sampel, distribusi juga menunjukkan kecenderungan yang sama, yaitu didominasi pada kategori tinggi (18 responden dari 30 sampel). Hasil tersebut menunjukkan bahwa mayoritas mahasiswa Program Studi Statistika memiliki tingkat pemanfaatan Artificial Intelligence (AI) yang tinggi dalam mendukung proses pembelajaran. Dengan kata lain, AI telah dimanfaatkan secara luas oleh mahasiswa, baik untuk membantu memahami materi, mengerjakan tugas, mencari referensi, maupun mendukung proses belajar secara mandiri. Hal ini mengindikasikan bahwa AI telah menjadi salah satu teknologi pendukung yang penting dalam kegiatan pembelajaran mahasiswa.
### Histogram Kategori Pemanfaatan AI
![image](https://github.com/cokordedewi02-star/TWO-STAGE-CLUSTER-SAMPLING-DESIGN/blob/main/BAR%20CHART%20KATEGORI%20TINGKAT%20PEMANFAATAN%20AI.png?raw=true)
### Interpretasi
Barchat estimasi kategori pemanfaatan Artificial Intelligence (AI), diatas menunjukkan bahwa kategori rendah tidak memiliki nilai (0), sedangkan kategori sedang memiliki jumlah yang lebih kecil dibandingkan kategori tinggi. Sementara itu, kategori tinggi merupakan kategori dengan nilai tertinggi. Hal ini menunjukkan bahwa sebagian besar mahasiswa Program Studi Statistika berada pada kategori tinggi dalam pemanfaatan AI, yang mengindikasikan bahwa AI sudah banyak digunakan dalam mendukung proses pembelajaran, seperti membantu memahami materi, mengerjakan tugas, mencari referensi, serta mendukung pembelajaran mandiri
### Pembahasan
Berdasarkan hasil estimasi menggunakan metode Two-Stage Cluster Sampling, diperoleh rata-rata skor tingkat pemanfaatan Artificial Intelligence (AI) sebesar 39.791. Nilai tersebut merupakan estimasi rata-rata skor pemanfaatan AI pada populasi mahasiswa Program Studi Statistika yang diteliti. Nilai Standard Error (SE) sebesar 2.3153 menunjukkan besarnya galat baku dari estimasi rata-rata yang diperoleh. Nilai ini menggambarkan tingkat ketelitian estimasi, di mana semakin kecil nilai SE maka estimasi yang dihasilkan semakin stabil. Nilai Relative Standard Error (RSE) sebesar 5.82% menunjukkan bahwa hasil estimasi memiliki tingkat ketelitian yang sangat baik karena berada jauh di bawah batas 25%. Dengan demikian, estimasi rata-rata tingkat pemanfaatan AI dapat dikatakan cukup akurat dan reliabel. Interval kepercayaan 95%, diperoleh batas bawah sebesar 35.254 dan batas atas sebesar 44.329. Hal ini berarti rata-rata tingkat pemanfaatan AI pada populasi diperkirakan berada pada rentang tersebut dengan tingkat kepercayaan sebesar 95%. Nilai ini menunjukkan bahwa secara umum mahasiswa memiliki tingkat pemanfaatan AI pada kategori sedang hingga tinggi dalam mendukung proses pembelajaran. Nilai Design Effect (DEFF) sebesar 5.9188 menunjukkan adanya pengaruh desain pengambilan sampel terhadap varians estimasi. Nilai ini mengindikasikan bahwa terdapat kemiripan karakteristik responden dalam setiap cluster sehingga memengaruhi besarnya variasi hasil estimasi yang diperoleh. Oleh karena itu, penggunaan pembobotan pada metode Two-Stage Cluster Sampling diperlukan agar hasil estimasi tetap dapat merepresentasikan kondisi populasi secara lebih akurat.
Secara keseluruhan, nilai estimasi rata-rata sebesar 39.791 menunjukkan bahwa tingkat pemanfaatan Artificial Intelligence (AI) pada mahasiswa Program Studi Statistika berada pada kategori sedang hingga tinggi. Nilai tersebut merepresentasikan skor hasil pengukuran kuesioner, sehingga dapat menggambarkan bahwa AI telah cukup banyak dimanfaatkan oleh mahasiswa dalam mendukung proses pembelajaran seperti memahami materi, mengerjakan tugas, dan mencari referensi secara mandiri.
## Kesimpulan
Berdasarkan hasil analisis yang telah dilakukan, dapat disimpulkan bahwa:
1. Instrumen penelitian yang digunakan telah memenuhi syarat validitas dan reliabilitas. Seluruh butir pertanyaan memiliki nilai Corrected Item-Total Correlation (r.drop) lebih dari 0.30 sehingga dinyatakan valid, sedangkan nilai Cronbach's Alpha sebesar 0.8877 menunjukkan bahwa instrumen memiliki tingkat reliabilitas yang tinggi.
2. Berdasarkan metode Two-Stage Cluster Sampling, diperoleh estimasi rata-rata tingkat pemanfaatan Artificial Intelligence (AI) mahasiswa sebesar 39.791 dengan Standard Error (SE) sebesar 2.3153, Relative Standard Error (RSE) sebesar 5.82%, dan interval kepercayaan 95% sebesar 35.254–44.329.
3. Berdasarkan rentang skor total kuesioner (10–50), hasil estimasi rata-rata skor sebesar 39.791 berada pada kategori sedang hingga tinggi, yang menunjukkan bahwa secara umum mahasiswa memiliki tingkat pemanfaatan AI yang cukup tinggi dalam mendukung proses pembelajaran.
4. Hasil estimasi kategori menunjukkan bahwa 61,23% mahasiswa berada pada kategori tinggi, 38.77% berada pada kategori sedang, dan 0% berada pada kategori rendah. Hal ini mengindikasikan bahwa mayoritas mahasiswa Program Studi Statistika telah memanfaatkan AI secara luas untuk membantu memahami materi, mengerjakan tugas, mencari referensi, dan mendukung pembelajaran mandiri.
## Saran
1. Bagi mahasiswa, diharapkan dapat memanfaatkan Artificial Intelligence (AI) secara bijak dan bertanggung jawab sebagai pendukung proses pembelajaran, seperti untuk memahami materi, mencari referensi, dan membantu penyelesaian tugas, tanpa mengurangi kemampuan berpikir kritis dan orisinalitas dalam menyelesaikan pekerjaan akademik.
2. Bagi Program Studi Statistika, hasil penelitian ini dapat menjadi masukan untuk mengembangkan kebijakan atau memberikan edukasi mengenai penggunaan AI yang etis dan efektif dalam pembelajaran, sehingga mahasiswa dapat memperoleh manfaat yang optimal dari perkembangan teknologi tersebut.
3. Bagi peneliti selanjutnya, disarankan untuk menggunakan jumlah sampel yang lebih besar dan melibatkan lebih banyak program studi atau perguruan tinggi agar hasil penelitian dapat digeneralisasikan secara lebih luas. Selain itu, penelitian selanjutnya dapat menambahkan variabel lain, seperti literasi digital, motivasi belajar, atau prestasi akademik, sehingga diperoleh gambaran yang lebih komprehensif mengenai faktor-faktor yang memengaruhi pemanfaatan Artificial Intelligence (AI) dalam pembelajaran.
## Link Kuisioner
Link kuesioner dapat diakses melalui:
https://forms.gle/zshXhyn8GXRbM6kRA
## Software Yang Digunakan
- RStudio
- Microsoft Exel
## Identitas Peneliti
Nama : Cokorde Putri Diana Dewi A

NIM : G1F02410003
