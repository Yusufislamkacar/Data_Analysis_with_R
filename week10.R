library(tidyverse)
library(nycflights13)
flights2 <- flights %>%
  select(year, time_hour, origin, dest, tailnum, carrier)
flights2

flights2 %>%
  left_join(airlines)#carrier'e gore birlestirdi.

flights2 %>%
  left_join(weather %>%
    select(origin, time_hour, temp, wind_speed))#left_join icinde pipe kullanimi

nycflights13::airlines
nycflights13::airports
nycflights13::flights
nycflights13::planes
nycflights13::weather

flights2 %>% 
  left_join(weather %>% 
              select(origin, time_hour, temp))#time_hour ve origin stunlarini esleyecegimiz icin select ile sectik

flights2 %>%
  left_join(planes, join_by(tailnum))# anahtari acik yazabiliriz
planes

flights2 %>%
  left_join(airports %>% select(faa, origin_name = name),
            join_by(origin == faa)) %>%
  left_join(airports %>% select(faa, dest_name = name),
            join_by(dest == faa))



