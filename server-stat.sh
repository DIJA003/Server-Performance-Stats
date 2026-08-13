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
	echo ""
}

os_version(){
	echo "--- OS Version ---"
	if [ -f /etc/os-release ]; then
		grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
	else
		uname -a
	fi
 	echo ""
}

system_uptime() {
	echo "--- Uptime ---"
	uptime -p
	echo ""
}

load_average() {
	echo "--- Load Average ---"
	uptime | awk -F'load average: ' '{print $2}'
	echo ""
}

logged_in_users() {
	echo "--- Logged In Users ---"
	who
	echo ""
}

failed_login_attempts() {
	echo "--- Failed Login Attempts ---"
	if [ -f /var/log/auth.log ]; then
		grep "Failed password" /var/log/auth.log | tail -5
	elif command -v lastb &> /dev/null; then
		lastb -n 5 2>dev/null || echo "Run with sudo to view failed login attempts"
	else
		echo "No failed login log available on this system"
	fi
	echo ""
}

cpu_usage
memory_usage
disk_usage
top_cpu_proc
top_mem_proc
os_version
system_uptime
load_average
logged_in_users
failed_login_attempts
