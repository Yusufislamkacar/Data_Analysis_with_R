library(tidyverse)
library(nycflights13)
#----
filter(flights, month == 2, day == 15)
feb15 <- filter(flights, month == 2, day == 15)

filter(flights, month == 1 | month == 2)#is equal to:
jan_feb <- filter(flights, month %in% c(1, 2))

# practices:
#Filter flights whose dep_delay is more than 100 minutes and arr_delay is less than 100 minutes.
filter(flights, dep_delay > 100, arr_delay < 100)
#Filter flights whose origin is "JFK" and dest is "ACK".
filter(flights, origin == "JFK", dest == "ACK")
#. Filter flights that were delayed by at least an hour, but made up over 30 minutes in flight.
filter(flights, dep_delay >= 60, dep_delay - arr_delay > 30)

#PRACTICE: SORT FLIGHTS TO FIND THE FASTEST ONES
arrange(flights, desc(distance / air_time)) #NA degerler en sona gider.

#distinct(), bir veri setindeki bütün benzersiz satırları bulur.
distinct(flights, origin, dest)
distinct(flights, origin, dest, .keep_all = TRUE)#tum satirlarla beraber dondurur

#veri setinde kaç varış havalimanı var?
distinct(flights, dest)

#----
#mutate(), var olan sütunların fonksiyonu olan yeni sütunlar ekler. Satır sayısı hiçbir zaman değişmez.

mutate(flights,
       gain_mins = dep_delay - arr_delay,
       ave_speed_mph = distance / air_time * 60)
mutate(flights,
       gain_mins = dep_delay - arr_delay,
       ave_speed_mph = distance / air_time * 60,
       .before = 1)#normalde sona eklenen stunlari basa ekler.

mutate(flights,
       gain_mins = dep_delay - arr_delay,
       ave_speed_mph = distance / air_time * 60,
       .after = day)#days stunundan sonraya koyar.

mutate(flights,
       gain_mins = dep_delay - arr_delay,
       ave_speed_mph = distance / air_time * 60,
       .keep = "used")#yanlizca kullanilan stunlari tutar.

#Yalnızca yeni oluşturduğun değişkenleri tutmak için transmute() kullanılır.

transmute(flights,
          gain_mins = dep_delay - arr_delay,
          hours = air_time / 60,
          gain_per_hour = gain_mins / hours)#mutate(..., .keep = "none") ayni sonucu verir.

#Uçuşların ortalama hızını kilometre/saat olarak gösteren speed_kmh adında bir değişken oluştur:
mutate(flights, speed_kmh = distance / air_time * 60 * 1.6)

#Columns: select(), rename(), relocate()-----

#select(), değişkenlerin adlarına dayanarak işe yarar bir alt kümeye hızla odaklanmanı sağlar.

select(flights, year, month, day)
select(flights, year:day)        # year'dan day'e kadar
select(flights, -(year:day))     # bunlar dışındaki hepsi
select(flights, !(year:day))     # aynısı

#Belirli bir tipteki bütün sütunları seçmek için where() kullanılır. Character olan sütunlar:

select(flights, where(is.character))

#rename() var olan bütün değişkenleri tutar ve yalnızca birkaçının adını değiştirir. Kalıp: yeni ad = eski ad.
rename(flights, tail_num = tailnum)
#relocate() değişkenleri taşır. Varsayılan olarak onları en başa alır; .before ya da .after ile hedef gösterebilirsin.
relocate(flights, time_hour, air_time)
relocate(flights, time_hour, air_time, .before = dep_time)


#Groups: group_by(), summarize(), slice_*()-----
#group_by(), veri setini analizin için anlamlı gruplara ayırır.
group_by(flights, month)

monthly <- group_by(flights, month)
class(monthly)#yeni bir class degeri ekledi. Grouped_df isminde.


by_day <- group_by(flights, year, month, day)#birden fazla degiskene gore guruplama.
by_day


not_by_day <- ungroup(by_day)
class(not_by_day)

#summarize() anlamlı özetler üretir: bir data frame'i tek satıra indirger.
summarize(flights, delay = mean(dep_delay))
summarize(flights, delay = mean(dep_delay, na.rm = TRUE))

by_day <- group_by(flights, year, month, day)
summarize(by_day, delay = mean(dep_delay, na.rm = TRUE))

slice_head(df, n = 1)	#Her grubun ilk satırını
slice_tail(df, n = 1)	#Her grubun son satırını
slice_min(df, x, n = 1)	#x değeri en küçük olan satırı
slice_max(df, x, n = 1)	#x değeri en büyük olan satırı
slice_sample(df, n = 1)	#Rastgele bir satırı

