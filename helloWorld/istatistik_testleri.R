# shapiro-wilk
veri <- read.csv("data/its_veriler.csv")
hist(iris$Sepal.Length)
shapiro.test(x = iris$Sepal.Length) # p = 0.01, normal dağılmamış

hist(veri$sinif)
shapiro.test(x = veri$sinif)

# büyük veriler
df <- read.csv("data/StudentsPerformance.csv")
hist(df$math.score)
shapiro.test(x = df$math.score) # p = 0.0001, normal dağılmamış

temizlenmis <- df$math.score[-which(df$math.score < 30)] 
hist(temizlenmis) # normal dağılmışa benziyor
shapiro.test(x = temizlenmis) # p = 0.0035, normal dağılmamış
# 500+ verilerde shapiro-wilk yanlış sonuçlar verebiliyor.


# ÖRNEKLEMİ KÜÇÜLTTÜĞÜMÜZDE NORMALLİK ARTIYOR.
shapiro.test(temizlenmis[1:100]) # 0.8092, normal dağılıyor
shapiro.test(temizlenmis[100:200]) # 0.0821, normal dağılıyor
shapiro.test(temizlenmis[200:300]) # 0.1997, normal dağılıyor

# RASTGELE ÖRNEKLEM ALABİLİRİZ.
shapiro.test(sample(temizlenmis, size = 100)) # 0.1967, normal dağılıyor

# 50 KERE RASTGELE ÖRNEKLEM ALIYORUZ.
sonuclar <- numeric(50)
for(i in 1:50) {
  ornek <- sample(temizlenmis, size = 100)
  sonuc <- shapiro.test(ornek)
  sonuclar[i] <- sonuc$p.value
}

mean(sonuclar) # ortalama p değerimiz 0.4355, normal dağılıyor
any(sonuclar < 0.05) # 0.05'ten küçük bir değer yok, normal dağılıyor

