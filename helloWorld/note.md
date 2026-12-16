# İstatistik Notları

## dağılımlar

- kesikli dağılımlar

  - bernoulli dağılımı

  - binom dağılımı

  - poission dağılımı

  - hipergeometrik dağılım

- sürekli dağılımlar

  - uniform dağılım

  - üstel dağılım

  - normal dağılım

### bernoulli dağılımı

tek denemede gerçekleşen olayların olasılığının hesaplanması, iki tane sonucu vardır: yazı tura gibi, ameliyat başarılı/başarısız olacak mı.

### binom dağılımı

bağımsız olarak n kez tekrarlanan bernoulli denemesidir: 50 kere yazı tura atmak, 30 farklı hastaya yapılan ameliyatlar başarılı/başarısız olacak mı gibi. deneyler süresince denek veya deneme sayısı değişmemeli; denemeler bağımsız olmalı ve her denemede iki olası sonuç olmalıdır.

### poisson dağılımı

belirli bir zaman aralığında/alanda/hacimde nadir veya bağımsız gerçekleşen olayların kaç kez meydana geldiğini modelleyen kesikli dağılımdır: bir acil servise 1 saatte kaç hasta gelir gibi. olaylar bağımsız, ortalama olay oranı sabit ve eşzamanlılık (iki olay aynı anda gerçekleşemez) yoktur.

### hipergeometrik dağılım

sonlu bir popülasyondan iadesiz **(çekilen şey tekrardan yerine koyulmuyor, her seçimde havuz küçülüyor ve seçim olasılıkları değişiyor)** seçim yapıldığında belirli bir başarı sayısını modelleyen kesikli olasılık dağılımıdır. **binom dağılımda iadeli bir seçim mümkünken (veya popülasyon sonsuzsa) seçilen geri koyulduğu için her denemede başarı şansı sabittir (bağımsız deneme).** örn: bir torbadan bulunan kırmızı-siyah-mavi toplar çekildikçe diğer topların çekilme olasılığı da değişiyor.

### uniform (tekdüze) dağılım

tüm olası sonuçlar tamamen eşit şansa sahiptir: zar attığında her bir sayının 1/6 olasılıkla gelmesi **(kesikli uniform),** 0 ile 10 aralığındaki sonsuz sayıdan herhangi birinin gelmesi **(sürekli uniform)** gibi.

### exponential (üstel) dağılım

bağımsız olayların meydana geldiği bir süreçte iki olay arasındaki bekleme süresi (veya mesafeyi) modelleyen sürekli olasılık dağılımıdır: acil servise gelen iki adet hastanın gelişi arasında geçen süre gibi. **poisson dağılımına benzer olup poisson dağılımı, belirli bir zaman aralığında gerçekleşen kaç adet olay olduğunu belirtirken (kesikli), üstel dağılımda bir sonraki olay için geçmesi gereken süre ölçülür (sürekli).**

### normal dağılım

verilerin ortalama değer etrafında simetrik olarak kümelendiği, uç değerlere gidildikçe olasılığın azaldığı **sürekli** bir dağılım olup çan eğrisi şeklindedir: insan boyu, kan basıncı, sınav notları gibi

µ ± 1σ aralığında verilerin yaklaşık %68.27'si, µ ± 1σ aralığında %95,45'i ve µ ± 3σ aralığında %99,73'ü yer alır.

ortalaması 0, standart sapması 1 olan normal dağılıma **standart normal dağılım** denir.

> **Büyük sayılar kanununa göre veri sayısı arttıkça elde eden sonucun güvenirliği artar.**

> **Merkezi limit teoremine göre popülasyon dağılımı ne olursa olsun yeterli sayıda örnek alındığında alınan örneklemin verileri normal dağılır. (en az 30 tane veri)**

------------------------------------------------------------------------

## istatistiğe giriş

popülasyon/evren hakkında bilgi edinilmek istenilen tüm elemanların kümesidir. örneklem ise evrenin içerisinden alınan ve ölçüm yapılan küçük alt gruptur. örneklemin evreni ne kadar iyi temsil ettiğine temsiliyet denir, yanlı örneklem seçimleri evreni iyi temsil etmeyebilir.

bir gözlemden diğerine değişebilen ve farklı değerler alabilen herhangi bir ölçüme değişken denir. bağımsız değişkenlere bağlı olan değişkenlere bağımlı değişken denir.

bir gruptaki ölçümlerin diğer gruptaki ölçümlerle hiçbir bağlantısının ve eşleşmesinin olmadığı örnekleme **bağımsız örneklem** denir: kadın ve erkeklerin boy ortalaması, deney ve plasebo gruplarına verilen tansiyon ilacının etkisi gibi. ölçümlerin aynı bireyden tekrar tekrar alınması veya aralarında bir bağ olan eşleştirilmiş ikililerden oluşan örnekleme **bağımlı örneklem** denir: aynı 30 hastanın diyetten önceki ve sonraki kiloları, aynı kişinin sol ve sağ göz görme keskinliği, hastalara tansiyon ilacı verildikten sonra hastalardan her saat başı ölçülen tansiyon değerleri gibi.

veri ve değişkenlere ilişkisel analizler (tek örneklem/örneklem grupları bazında) veya grup karşılaştırmaları (tek örneklem/çok örneklem) gibi testler yapılabilir. böylece elimizdeki örneklemden yola çıkarak popülasyon hakkında belirli olasılıklarla yorum yapabiliriz.

verilerin parametrik olup olmaması seçeceğimiz istatistiksel test açısından önemlidir. elimizde parametrik veriler var ise dağılım çeşidine göre verilerin şeklini, konumunu ve tüm olasılıkları belirli matematiksel parametrelerle tanımlayabiliriz (matematiksel fonksiyon gibi, elimizdeki değişkenlerle sonucu bulabiliriz). **parametrik yaklaşım ile verileri belirli bir matematiksel kalıba (genelde normal dağılıma) uyduğunu varsayarız ve az veriyle güçlü tahminler yapabiliriz. parametrik olmayan verileri matematiksel olarak teorik bir şekle sokamayacağımızı varsayar ve verinin sıralamaları veya medyanı ile işlem yaparız. aşırı çarpık veya aykırı değer içeren verilerde daha güvenilirdir.**

------------------------------------------------------------------------

## istatistiksel testler

### normallik testleri

shapiro-wilk ve kolmogrov simirnov testleri ile normalliği test edebiliriz. **örneklem boyutu 30'dan küçük ise kolmogrov simirnov testi, 30'dan büyük ise shapiro-wilk testleri yapılır.**

H0: dağılım normal dağılıma eşittir.

H1: dağılım normal dağılıma eşit değildir.

p \> 0.05 ise H0 hipotezi reddedilemez. (%95 güvenle)

------------------------------------------------------------------------

### tek örneklem t-testi (student's t test)

tek bir örneklemin aritmetik ortalamasının önceden bilinen veya teorik olarak kabul edilen sabit bir referans değerinden istatistiksel olarak anlamlı düzeyde farklı olup olmadığını test eden hipotez testidir. **eldeki örneklem dışarıdaki sabit bir değer standart ile karşılaştırılır.**

**bağımsız seçilen ve normal dağılan bir örneklemde, sürekli sayısal değişkene uygulanabilir. (normallik sağlanmazsa tek örneklem wilcoxon işaretli sıralar testi kullanılır)**

H0: örneklemin geldiği evrenin ortalaması referans değere eşittir.

**H1: örneklemin geldiği evren ortalaması referans değere eşit değildir (çift yönlü) veya örneklemin geldiği evren ortalaması referans değerden büyüktür / küçüktür (tek yönlü)**

p \> 0.05 ise H0 hipotezi reddedilemez. (%95 güvenle)

------------------------------------------------------------------------

### wilcoxon işaretli sıra testi

**normal dağılımın sağlanmadığı** tek bir örneklemin **medyanını** sabit bir referans değerle kıyaslamak veya bağımlı iki ölçüm arasındaki farkı test etmek için kullanılır. **tek örneklem t-testi ve eşleştirilmiş (paired) t-testinin normal dağılmayan verilerdeki karşılığıdır. veriler sıralı veya sürekli sayısal ölçekte olmalıdır.**

H0: örneklemin medyanı referans değere eşittir.

H1: örneklemin medyanı referans değerden farklıdır.

p \> 0.05 ise H0 hipotezi reddedilemez. (%95 güvenle)

------------------------------------------------------------------------

### bağımsız iki örneklem testi

birbirinden tamamen ayrı iki farklı grubun ortalamaları arasındaki farkın şans eseri mi yoksa gerçek ve istatistiksel olarak anlamlı bir fark mı olduğunu ölçen hipotez testidir. **(örnek olarak yeni bir ilacı alan 40 hasta ile plasebo alan tamamen farklı 40 hastanın kan basıncı değerlerini karşılaştırmak)** iki örneklem de birbirinden bağımsız olmalıdır, iki örneklem de normal dağılmalıdır. örneklem verileri popülasyondan rastgele seçilmeli ve sürekli olmalıdır. **iki örneklemin varyansları homojen olmalıdır.**

H0: A grubunun ortalaması B grubuna eşittir.

Ha: A grubunun ortalaması B grubuna eşit değildir.

p \> 0.05 ise H0 hipotezi reddedilemez. (%95 güvenle)

------------------------------------------------------------------------

### homojen varyanslılık testleri

varyans, standart sapmanın karesi olup veri setindeki verilerin ne kadar ortalamadan saçıldığını gösterir. homojen varyanslılık karşılaştırılan farklı grupların verilerinin kendi ortalamaları etrafında **benzer genişlikte yayılmasıdır yani grupların gerçek popülasyon varyanslarının yaklaşık olarak eşit olmasıdır.**

#### bartlett testi

birden fazla bağımsız değişken üzerine uygulanabilir. veriler normal dağılım gösterdiğinde tercih edilebilir.

#### levene testi

tek bir bağımsız değişken üzerine uygulanabilir. veriler normal dağılmadığında tercih edilebilir.

#### fligner-killeen testi

birden fazla bağımsız değişken üzerine uygulanabilir. daha çok non-parametrik bir testtir.

------------------------------------------------------------------------
