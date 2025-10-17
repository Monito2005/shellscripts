#!/bin/bash 
#This scrpit backs up a directory of your choice

echo -e "What directory do you want to backup?-->\c"
read ANS

echo "Preforming backup....."
sleep 3
FILE='echo $ANS | sed s#/#-#g'
DATE='date +%F'
tar -zcvf ~/backup-$FILE-$DATE.tar.gz $ANS

echo "Backup completed succesfully tp ~/backup-$FILE-$DATE.tar.gz"
