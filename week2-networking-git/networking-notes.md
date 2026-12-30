1. Total IPs in any CIDR block (/X): Calculate 2^(32 - X)
	• /24 -> \(2^8 = \mathbf{256}\) total IPs (changes only the 4th octet: 0–255)
	• /26 -> \(2^6 = \mathbf{64}\) total IPs
	• /28 -> \(2^4 = \mathbf{16}\) total IPs
	• /16 -> \(2^{16} = \mathbf{65,536}\) total IPs (changes the 3rd & 4th octets)
2. Usable IPs inside an AWS Subnet: Always subtract 5 from the total (Total IPs - 5) because AWS reserves the first 4 IPs and the last 1 IP in every subnet. (Example: A /28 has \(16 - 5 = \mathbf{11}\) usable IPs).
3. Private IP Ranges (RFC 1918): Every AWS VPC must use one of these three private ranges:
	• 10.0.0.0/8 (10.0.0.0 – 10.255.255.255)
	• 172.16.0.0/12 (172.16.0.0 – 172.31.255.255)
	  192.168.0.0/16 (192.168.0.0 – 192.168.255.255
