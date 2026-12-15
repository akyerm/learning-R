# SHAPIRO-WILK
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

##################################################################

# T-TEST
df <- iris
hist(iris$Sepal.Length)
shapiro.test(iris$Sepal.Length) # normalliğe bakıyoruz
t.test(x = iris$Sepal.Length, mu = 3, alternative = "two.sided", conf.level = 0.95) 
# H0: sepal.length ortalaması 3'e eşittir
# Ha: sepal.length ortalaması 3'e eşit değildir (two-sided)
# p < 0.05 çıkıyor, Ha kabul edilir.
# güven aralığına göre 5.709732 ve 5.976934 arası değerler p > 0.05 çıkıyor

t.test(x = iris$Sepal.Length, mu = 5.8, alternative = "two.sided", conf.level = 0.95) 
# H0: sepal.length ortalaması 5.8'e eşittir
# Ha: sepal.length ortalaması 5.8'e eşit değildir (two-sided)
# p > 0.05 çıkıyor, H0 kabul edilir.

t.test(x = iris$Sepal.Length, mu = 3, alternative = "less", conf.level = 0.95) 
# H0: sepal.length ortalaması 3' eşit veya büyüktür
# Ha: sepal.length ortalaması 3'ten küçüktür (one-sided)
# p = 1 çıkıyor, H0 kabul edilir.

t.test(x = iris$Sepal.Length, mu = 3, alternative = "greater", conf.level = 0.95) 
# H0: sepal.length ortalaması 3' eşit veya küçüktür
# Ha: sepal.length ortalaması 3'ten büyüktür (one-sided)
# p < 0.05 çıkıyor, Ha kabul edilir.

# büyük verilerde t testi, n = 100
df <- read.csv("data/StudentsPerformance.csv")
mean(df$math.score) # 66.089
t.test(df$math.score, mu = 70) # ortalamanın 70 olamayacağını söylüyor

# random örneklemler alarak t testi yapabiliriz
orneklem1 <- sample(df$math.score, 50)
t.test(orneklem1, mu = 70) # p = 0.21, ort. 70'e eşit olduğunu söylüyor.

orneklem2 <- sample(df$math.score, 50)
t.test(orneklem2, mu = 70) # p = 0.97, ort. 70'e eşit olduğunu söylüyor.

sonuclar <- numeric(50)
for(i in 1:50) {
  ornek <- sample(df$math.score, size = 50)
  sonuc <- t.test(ornek, mu = 70)
  sonuclar[i] = sonuc["p.value"]
}

mean(as.numeric(sonuclar))

#####################################

# WILCOXON İŞARETLİ SIRALAR TESTİ, TEK ORNEKLEM

?wilcox.test 
# H0: medyan <mu>ye eşittir
# Ha: medyan <mu>ye eşit değildir

data <- warpbreaks
hist(data$breaks) # normal dağılmıyor, sağa çarpık
shapiro.test(data$breaks) # p < 0.01

wilcox.test(x = data$breaks, mu = 40) 
median(data$breaks) # 26

wilcox.test(x = data$breaks, mu = 40, alternative = "less") 
# Ha: medyan 40'tan küçüktür
# p < 0.01 oluyor, Ha kabul edilir.

wilcox.test(x = data$breaks, mu = 40, alternative = "greater") 
# Ha: medyan 40'tan büyüktür
# p = 1 oluyor, Ha reddedilir.