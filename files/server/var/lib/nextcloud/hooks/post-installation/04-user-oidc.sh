#!/bin/bash

cd /var/www/html

if [[ -f /config/user_oidc ]]; then
	source /config/user_oidc

	if [[ "x$ENABLED" == "x" ]]; then
		exit
	elif [[ "x$PROVIDER_ID" == "x" ]]; then
		echo "ERROR: Mssing OpenID Connect Provider ID"
		exit
	elif [[ "x$CLIENT_ID" == "x" ]]; then
		echo "ERROR: Mssing OpenID Connect Client ID"
		exit
	elif [[ "x$CLIENT_SECRET" == "x" ]]; then
		echo "ERROR: Mssing OpenID Connect Client Secret"
		exit
	elif [[ "x$DISCOVERY_URL" == "x" ]]; then
		echo "ERROR: Mssing OpenID Connect Discovery URL"
		exit
	elif [[ "x$SCOPE" == "x" ]]; then
		echo "ERROR: Mssing OpenID Connect Scope"
		exit
	else
		echo "Upserting OpenID Connect Provider $PROVIDER_ID..."
		./occ user_oidc:provider -c "$CLIENT_ID" -s "$CLIENT_SECRET" -d "$DISCOVERY_URL" -o "$SCOPE" "$PROVIDER_ID"
	fi
fi

