library(tidyverse)
#CSV dosyası ve read_csv()-----

dir.create("data")# klasor olusturduk
students <- read_csv("https://pos.it/r4ds-students-csv")
write_csv(students, "data/students.csv")


students <- read_csv("data/students.csv",
                     na = c("N/A", "", "NA"))# R csv icindeki "" ve "NA" hucreleri NA olarak belirler. Students icerisinde N/A olarak yazilmis bunu R'a ogretiyoruz.
students

#Sütun adları: rename() ve clean_names()----
students <- students %>%
  rename(
    student_id = `Student ID`,
    full_name = `Full Name`
  )#stun isimlerinde bosluk oldugu icin ters tirnakla yazilmisti. bunu degistiriyoruz.

install.packages("janitor")#isimleri kisa yoldan degistirmek icin kurduk
library(janitor)

students <- students %>%
  clean_names()#janitor kutuphanesinden gelen bir fonksiyon.
students

students <- students %>% 
  mutate(meal_plan = factor(meal_plan),#meal plan stununu factore cevirdik.
         age = parse_number(if_else(age == "five", "5", age)))

students#veriler duzenlendi.


#Başka ayraçlar: read_csv2, read_tsv, read_delim----
read_csv2()#noktali virgulle ayrilmis csv
read_tsv()#tabla ayrilmis dosya
read_delim()#herhangi bir ayracla yapilimis dosya.

tr <- "isim;not
Ayşe;3,5
Mehmet;2,75"
read_csv(tr)
read_csv2(tr)#Turkce'de bu kullanilir.

read_delim("a|b|c
1|2|3", delim = "|")#| e gore ayirmasini soyledik.
read_delim("a|b|c
1|2|3")#kendisi tahmin etti.


#readr türü nasıl tahmin eder?----
read_csv("
  logical,numeric,date,string
  TRUE,1,2021-01-15,abc
  false,4.5,2021-02-15,def
  T,Inf,2021-02-16,ghi
")#stun tiplerini kendisi belirledi.

#problems() ve col_types-----
col_logical()	#mantıksal
col_double()	#gerçel sayı
col_integer()	#tam sayı
col_character()	#metin
col_factor()	#factor
col_date()	#tarih
col_datetime()	#tarih-saat
col_number()	#esnek sayı: sayı olmayan kısımları atar; para birimleri için ideal
col_skip()	#sütunu atlar: sonuçta yer almaz

deneme <- read_csv("item,price,code
Kalem,\"$1,250.50\",A1
Defter,\"$3.75\",B2",
         col_types = list(price = col_number(), code = col_skip()))#price stununu number olarak almasini soyledik.
problems(deneme)#cevrilemeyen degerler NA olur.

#Birden çok dosyayı okumak----
sales_files <- c("data/01-sales.csv",
                 "data/02-sales.csv",
                 "data/03-sales.csv")
read_csv(sales_files, id = "file")#id hangi satirin hangi stundan geldigine gore belirlenir.
sales_files <- list.files("data", pattern = "sales\\.csv$", full.names = TRUE)#sales.csv ile biten dosyalari alir.
list.files("data", pattern = "sales", full.names = TRUE)#adinda sales gecen dosyalari dondurur.

sales_files

#Dosyaya yazmak: CSV ve RDS----
write_csv(students, "students_new.csv")
read_lines("students_new.csv")
read_csv("students_new.csv")#stunlarin turleri sifirlandi.

write_rds(students, "students.rds")#stun turlerini saklamak icin ozel R dosya formati.
read_rds("students.rds")

#Excel'den okumak: read_excel()----

install.packages(c("readxl", "writexl"))
library(readxl)
library(writexl)
write_xlsx(students, "students.xlsx")
students <- read_excel("data/students.xlsx")#dosya henuz yok
students

read_excel(
  "data/students.xlsx",
  col_names = c("student_id", "full_name", "favourite_food",
                "meal_plan", "age"),#baslik isimlerini biz verdik
  skip = 1#eski basliklari atladik.
)


read_excel(
  "data/students.xlsx",
  col_names = c("student_id", "full_name", "favourite_food",
                "meal_plan", "age"),
  skip = 1,
  na = c("", "N/A")#eksik degerleri na olarak kaydet.
)


students <- read_excel(
  "data/students.xlsx",
  col_names = c("student_id", "full_name",
                "favourite_food", "meal_plan",
                "age"),
  skip = 1,
  na = c("", "N/A"),
  col_types = c("numeric", "text", "text",
                "text", "text")#stun turlerini belirledik.
)
students
students <- students %>%
  mutate(
    age = if_else(age == "five", "5", age),
    age = parse_number(age)
  )
students

#Sayfalar, hücre aralıkları ve write_xlsx()----
excel_sheets("data/penguins.xlsx")#kac adet sheets var?
read_excel("data/penguins.xlsx",
           sheet = "Torgersen Island")#belli bir sheetsi secmek.


penguins_biscoe <- read_excel(
  "data/penguins.xlsx",
  sheet = "Biscoe Island", na = "NA")
penguins_biscoe#eksik degerlerin ayzimini guncelle


read_excel("data/penguins.xlsx",
           sheet = "Biscoe Island",
           na = "NA",
           range = "A10:H20",#belli bolumunu okumak
           col_names = FALSE)


bake_sale <- tibble(
  item     = factor(c("brownie", "cupcake",
                      "cookie")),
  quantity = c(10, 5, 8)
)
write_xlsx(bake_sale, path = "data/bake-sale.xlsx")#excele yazma.
read_excel("data/bake-sale.xlsx")#factor yapisi bozuldu.

