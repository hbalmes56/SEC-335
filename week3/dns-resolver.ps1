param($network, $dns)

1..254 | ForEach-Object { 
	$ip = "$network.$_"
	try {
		$result = Resolve-DnsName $ip -Server $dns -Type PTR -ErrorAction Ignore 
		Write-Host "$ip $($result.NameHost)"
	}
	catch {
	}
}
