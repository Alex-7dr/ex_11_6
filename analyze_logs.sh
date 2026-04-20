#!/bin/bash

LOG_FILE="access.log"
REPORT_FILE="report.txt"

echo "Отчет о логе веб-сервера" > $REPORT_FILE
echo "===================" >> $REPORT_FILE

total_requests=$(wc -l < $LOG_FILE)
echo "Общее количество запросов: $total_requests" >> $REPORT_FILE

unique_ips=$(awk '{print $1}' $LOG_FILE | sort | uniq | wc -l)
echo "Количество уникальных IP-адресов: $unique_ips" >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "Количество запросов по методам:" >> $REPORT_FILE
awk -F\" '{print $2}' $LOG_FILE | awk '{count[$1]++} END {for (method in count) print method, count[method]}' >> $REPORT_FILE

# 4. Самый популярный URL (строго через awk)
most_popular_url=$(awk -F\" '{print $2}' $LOG_FILE | awk '{count[$2]++} END {
    max=0
    for (url in count) {
        if (count[url] > max) {
            max = count[url]
            popular = url
        }
    }
    print popular
}')
echo "" >> $REPORT_FILE
echo "Самый популярный URL: $most_popular_url" >> $REPORT_FILE

echo ""
echo "Отчет сохранен в файл $REPORT_FILE"