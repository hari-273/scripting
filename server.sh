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


