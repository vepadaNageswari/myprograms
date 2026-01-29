#!/bin/bash

# seconds since epoch 
secs=$EPOCHSECONDS
days=$((secs / 86400))

# day of week (1970-01-01 was Thursday)
day_of_week=$(( (days + 4) % 7 ))
weekdays=(sun mon tue wed thu fri sat)

# year calculation
year=1970

while true; do
    leap=0
    if (( (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0) )); then
        leap=1
    fi

    days_in_year=$((365 + leap))

    if (( days >= days_in_year )); then
        days=$((days - days_in_year))
        year=$((year + 1))
    else
        break
    fi
done

# month calculation
months=(jan feb mar apr may jun jul aug sep oct nov dec)
month_days=(31 28 31 30 31 30 31 31 30 31 30 31)

if (( leap == 1 )); then
    month_days[1]=29
fi

month=0
while (( days >= month_days[month] )); do
    days=$((days - month_days[month]))
    month=$((month + 1))
done

day=$((days + 1))

# final output
printf "%s %s %d %d\n" "${weekdays[day_of_week]}" "${months[month]}" "$day" "$year"
