#!/bin/bash

APP_DIR="/app"

DATA_DIR="/.local/share/Archipelago"
PLAYERS_DIR="${DATA_DIR}/Players"
OUTPUT_DIR="${DATA_DIR}/output"

mkdir -pv "${PLAYERS_DIR}"
mkdir -pv "${OUTPUT_DIR}"

if [[ -n $(ls -A "${OUTPUT_DIR}") ]]
then
	ZIP_FILE=$(ls ${OUTPUT_DIR}/*.zip | head -n1)
	cd "${DATA_DIR}"

	if [[ -z "${SSL_CERT_PATH}" || -z "${SSL_CERT_KEY_PATH}" ]]
	then
		echo "entrypoint.sh: Hosting without SSL encryption."
		exec python "${APP_DIR}/MultiServer.py" "${ZIP_FILE}"
	else
		echo "entrypoint.sh: Hosting with SSL encryption."
		exec python "${APP_DIR}/MultiServer.py" "${ZIP_FILE}" \
			--cert "${SSL_CERT_PATH}" \
			--cert_key "${SSL_CERT_KEY_PATH}"
	fi

else
	cd "${DATA_DIR}"
	echo "entrypoint.sh: Generating a new game."
	exec python "${APP_DIR}/Generate.py"
fi

