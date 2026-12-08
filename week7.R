library(tidyverse)
?mpg

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point()

cor(mpg$displ, mpg$hwy)#corolasyon hesabi

ggplot(mpg, aes(displ, hwy, shape = cyl)) + geom_point()
typeof(mpg$cyl)#goruldugu gibi cyl integer bir deger. Shape ozelligine sedece factor veri turu baglanabilir.

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(color = "blue")#rengi elle ayarladik. AES icinde degil.
#aes icinde oldugunde bir degiskene baglanir. eger aes disindaysa sabit bir ayar demektir.

length(colors())
head(colors(), 8)

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(size = 1)

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(size = 5)

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(shape = 21, fill = "yellow")#21. sekili kullan anlamina geliyor.

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_smooth()

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_smooth(aes(linetype = drv))

ggplot(mpg, aes(x = displ, y = hwy,
                color = drv)) +
  geom_point() +
  geom_smooth(aes(linetype = drv))#birden cok geom kullanmak.


ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_smooth(aes(group = drv))#group lejant ve renk eklemez

ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point()+
  geom_point(
    data = mpg %>% filter(class == "2seater"),
    color = "red"
  )+
  geom_point(
    data = mpg %>% filter(class == "2seater"),
    shape = "circle open", size = 4,
    color = "red"
  )#filter kullanarak birden fazla geom point uyguladik.

#Facets: facet_wrap()----
#Grafiğini facet'lere bölebilirsin: her biri verinin bir alt kümesini gösteren küçük 
#alt grafikler. Tek bir değişkene göre bölmek için facet_wrap() kullanılır.
#İlk argümanı bir formüldür: ~ ve ardından bir değişken adı. 
#Bu değişken kategorik ya da kesikli (az değerli) olmalıdır.

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  facet_wrap(~cyl)#cyl'ye gore grafigi bol

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  facet_wrap(~cyl, nrow = 1)#nrow ile tek satira yerlestirmesini soyledik


ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  facet_wrap(~displ)

#iki değişkenin birleşimine göre bölmek için facet_grid() kullanılır
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  facet_grid(drv ~ cyl)

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  facet_grid(drv ~ cyl,
             scales = "free_y")#eksenleri bagimsiz hale getirmeye yarar. y eksenlerinin araliklari farkli.

##practice----
#Create a scatterplot of hwy vs displ where the points are pink filled-in triangles.

ggplot(mpg, aes(x = hwy, y = displ))+
  geom_point(shape = 17,  color = "pink", size = 3)

#Make a scatterplot of hwy vs displ with one panel per class and points coloured by drv
ggplot(mpg, aes(hwy, displ))+
  geom_point(aes(color = drv))+
  facet_wrap(~class)

#Add a smooth line for all cars together on top of points coloured by drv. (Hint: global or local mapping?)
ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(aes(color = drv))+
  geom_smooth()

#What happens if you facet on a continuous variable, e.g. facet_wrap(~hwy)?
ggplot(mpg, aes(x = displ, y = hwy))+
  geom_point(aes(color = drv))+
  facet_wrap(~hwy)
