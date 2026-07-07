
# usage: ./ip_collector.sh hosts.txt


>ipinfo.txt

echo "Please wait..."
while read address; do
	info=$(ssh -n -o StrictHostKeyChecking=no -o ConnectTimeout=3 $address "hostname && ip -4 addr show | awk '/inet / {print \$2}'" 2>/dev/null)
	if [[ $? -ne 0 ]]; then
		echo "$address: not reachable" >> ipinfo.txt
	else
		echo "$address: $info" >> ipinfo.txt
	fi
done < $1
#cat ipinfo.txt
