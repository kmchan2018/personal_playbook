
BEGIN {
    FS = "|"
}

/^(afrinic|apnic|arin|lacncc|ripencc)\|[A-Z]{2}\|ipv[46]\|/ {
	if ($2 == REGION && $3 == FAMILY) {
		if (STARTED == "") {
			print ""
			printf "add element inet portknock whitelist_%s {\n", $3
			STARTED = "1"
		}

		if ($3 == "ipv4") {
			PREFIX = int(log($5) / log(2) + 0.8)
			printf "\t%s/%d,\n", $4, PREFIX
		}

		if ($3 == "ipv6") {
			printf "\t%s/%d,\n", $4, $5
		}
	}
}

END {
	if (STARTED != "") {
		print "}"
		print ""
	}
}

