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
