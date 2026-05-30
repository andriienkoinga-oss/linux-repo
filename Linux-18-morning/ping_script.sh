#!/bin/bash
ADDRESS="google.com"
MAX_TIME=100
MAX_FAILURES=3
failures=0

while true;
do
  RESULT=$(ping -c 1 "$ADDRESS" | grep 'icmp_seq')
  PING_TIME=$(echo "$RESULT" | awk -F'=' '{print $4}' | awk '{print $1}' | awk -F'.' '{print $1}')
  
  if [ -n "PING_TIME" ] && [ "$PING_TIME" -gt "$MAX_TIME" ]; then
     echo "Пинг $ADDRESS превышает $MAX_TIME"
  fi


  if [ -z "$PING_TIME" ]; then
     echo "Пинг не удался"
     ((failures++))
  else
       echo "Пинг $target_address успешен"
       failures=0   
  fi



  if [ "$failures" -ge "$MAX_FAILURES" ]; then     
    echo "Превышено максимальное количество неудачных попыток."    
    failures=0   
  fi   
  sleep 1 
done
