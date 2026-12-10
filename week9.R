library(tidyverse)
who
table1
table2
table3
table4a
table4b

#1. Her değişkenin kendi sütunu olmalı
#2. Her gözlemin kendi satırı olmalı
#3. Her değerin kendi hücresi olmalı

#pivot_longer(): veriyi uzatmak----
grades <- tribble(#tribble kullanimi.
  ~student, ~midterm, ~final, ~quiz1,
  "Ayşe",         78,     85,     90,
  "Mehmet",       65,     72,     80
)
grades

#Bir değişken birden çok sütuna dağılmış ise pivot_longer()
#Bir gozlem birden cok satira dagilmissa care pivot_wider()
table4a
table4a %>% 
  pivot_longer(c(`1999`, `2000`),
               names_to = "year",
               values_to = "cases") %>% 
  mutate(year = as.integer(year))#year degiskeni char olmustu int yaptik.

table4b

grades#her gozlem bir satirda bulunmali
grades %>% 
  pivot_longer(c(midterm, final, quiz1),
               names_to = "exam",
               values_to = "score") 

table4a

#pivot_wider(): veriyi genişletmek----
table2#bir gozlem 2 satira dagilmis durumda bunlari toplamamiz gerekiyor.
table2 %>% 
  pivot_wider(names_from = type,
              values_from = count)


table2 %>%
  pivot_wider(names_from = type, values_from = count) %>%
  identical(table1)#tablo 1 ile ayni
#pivot_longer(cols, names_to = "…", values_to = "…")
#pivot_wider(names_from = …, values_from = …)

#separate() ve unite()----
#separate() bir sütunu, bir ayraç karakterinin olduğu yerlerden bölerek birden çok sütuna ayırır.
table3
table3 %>% 
  separate(rate, into = c("cases", "population"))

table3 %>%
  separate(rate, into = c("cases", "population"), sep = "/")#belli bir ayrac icin sep parametresi kullanilir.

table3 %>%
  separate(rate, into = c("cases", "population"), convert = TRUE)#turleri uygun sekilde yeniden ayarlar.

table3 %>%
  separate(year, into = c("century", "year"), sep = 2)#sepe tam sayi vermek ona konum bildirmektir. Burada 2 karakterden sonra bol anlamina gelir.

#unite() separate()'in tersidir. cok stunu tek stunda birlestirir.

table5
table5 %>% 
  unite(new, century, year)#varsayilan olarak _ koyar. istemiyorsak sep = "" yapariz.


#Açık ve örtük eksik değerler----
stocks <- tibble(
  year   = c(2015, 2015, 2015, 2015, 2016, 2016, 2016),
  qtr    = c(   1,    2,    3,    4,    2,    3,    4),
  return = c(1.88, 0.59, 0.35,   NA, 0.92, 0.17, 2.66)
)
stocks

stocks %>%
  pivot_wider(names_from = year,
              values_from = return)

stocks %>%
  pivot_wider(names_from = year,
              values_from = return) %>%
  pivot_longer(
    cols = c(`2015`, `2016`),
    names_to = "year",
    values_to = "return",
    values_drop_na = TRUE#na olan satir yazilmaz.
  )
#complete(): bütün birleşimleri yaz
stocks %>%
  complete(year, qtr)#ortuk kayip degerleri de bulur.

