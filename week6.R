library(tidyverse)
library(palmerpenguins)

penguins
glimpse(penguins)

ggplot(data = penguins)
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm,
                     y = body_mass_g)
       )+
  geom_point()#standart bi geom data, mapping ve geom functiondan olusur.

ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm,
                     y = body_mass_g,
                     color = species)#ture gore renklendirmne yaptik.
)+
  geom_point()


ggplot(
  data = penguins,
  mapping = aes(x = flipper_length_mm,
                y = body_mass_g,
                color = species)
) +
  geom_point() +
  geom_smooth(method = "lm")#linear model eklendi


ggplot(
  data = penguins,
  mapping = aes(x = flipper_length_mm,
                y = body_mass_g)
) +
  geom_point(mapping = aes(color = species,
                           shape = species)) +#hem renk hem sekil ayrini eklendi.
  geom_smooth(method = "lm")

library(ggthemes)


ggplot(
  data = penguins,
  mapping = aes(x = flipper_length_mm, y = body_mass_g)
) +
  geom_point(aes(color = species, shape = species)) +
  geom_smooth(method = "lm") +
  labs(
    title = "Body mass and flipper length",
    subtitle = "Dimensions for Adelie, Chinstrap, and Gentoo Penguins",
    x = "Flipper length (mm)", y = "Body mass (g)",
    color = "Species", shape = "Species"
  ) +
  scale_color_colorblind()


#Bir değişken yalnızca küçük bir değer kümesinden birini alabiliyorsa kategoriktir. 
#Kategorik bir değişkenin dağılımı için bar chart kullan: her sütunun yüksekliği, 
#o x değerine sahip kaç gözlem olduğunu gösterir:
ggplot(penguins, aes(x = fct_infreq(species))) +#fct_infreq(), tidyverse ile yüklenen forcats paketindendir: bir factor'ın düzeylerini sıklıklarına göre (en sık önce) yeniden sıralar.
  geom_bar()

#Bir değişken geniş bir aralıkta değer alabiliyorsa ve değerlerini toplamak, çıkarmak ya da ortalamasını almak anlamlıysa sayısaldır. Sayısal değişkenler sürekli (continuous) ya da kesikli (discrete) olabilir. Sürekli değişkenler için yaygın görselleştirme histogramdır:
ggplot(penguins, aes(x = body_mass_g)) +
  geom_histogram(binwidth = 200)#bolme genisligi binwindth ile ayaralanir.

#sayısal bir değişken ile kategorik bir değişkenin ilişkisini göstermek için yan yana boxplot'lar (kutu grafikleri) kullan
ggplot(penguins, aes(x = species,
                     y = body_mass_g)) +
  geom_boxplot()

ggplot(penguins, aes(x = body_mass_g,
                     color = species,
                     fill = species)) +#boyama
  geom_density(linewidth = 0.75,#cizgi kalinligi
               alpha = 0.5)#alpha saydamliktir.

#İki kategorik değişkenin ilişkisini göstermek için yığılmış sütun grafikleri (stacked bar plots) kullan.
ggplot(penguins, aes(x = island, fill = species)) +
  geom_bar()

#Scatter plot, iki sayısal değişkenin ilişkisini göstermek için en sık kullanılan grafiktir:
ggplot(penguins, aes(x = flipper_length_mm,
                     y = body_mass_g)) +
  geom_point()


#grafikleri kaydetmek:
ggplot(penguins, aes(x = flipper_length_mm,
                     y = body_mass_g)) +
  geom_point()
ggsave(filename = "penguin-plot.png")


ggsave("penguin-plot.png", width = 6, height = 4,
       dpi = 300)    # kayit ayarlarini ayarlamak.