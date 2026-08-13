#!/bin/bash

cpu_usage(){
	echo "--- CPU Usage ---"
	top -bn1 | grep "Cpu(s)" | awk '{print "Total CPU Usage: "$2+$4"%"}'
	echo ""
}

memory_usage(){
	echo "--- Memory Usage ---"
	free -m | awk '/Mem:/ {printf "Used: %sMB (%.2f%%) Free: %sMB\n", $3, $3/$2*100, $4}'
	echo""
}

disk_usage(){
	echo "--- Disk Usage ---"
	df -h / | awk 'NR==2 {print "Used: "$3" ("$5") Free: "$4""}'
	echo ""
}

top_cpu_proc(){
	echo "--- Top 5 Processes"
	ps aux --sort=-%cpu | head -6
	echo ""
}

top_mem_proc(){
	echo "--- Top 5 Processes ---"
	ps aux --sort=-%mem | head -6
}

cpu_usage
memory_usage
disk_usage
top_cpu_proc
top_mem_proc

