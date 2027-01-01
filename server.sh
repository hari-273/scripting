#!/bin/sh

echo "##############" 

echo "# Disk Usage #" 

echo "##############"

df -h --total | awk '$1 == "total"{
	print "total space:	"$2
	print "used space:	"$3
	print "avail space:	"$4
	print "use %:		"$5
}'

echo "##########################"

echo "# Top 5 processes by CPU #"

echo "###########################"

ps -aux --sort=-%cpu | head -n 6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}'


echo "##########################"

echo "# Top 5 processes by MEM #"

echo "##########################"

ps -aux --sort=-%mem | head -n 6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}' 

echo "######################"

echo "# Total memory usage #"

echo "######################"

free -h | awk '/Mem: /{printf "Total:%s\nUsed:%s (%.2f%%)\nFree:%s (%.2f%%)\n",$2,$3,$3/$2*100,$4,$4/$3*100}'

echo "###################"

echo "# Total CPU usage #"

echo "###################"

top -bn1 | grep "%Cpu(s)" | awk '{print "Total Cpu usage:" 100-$8}'
