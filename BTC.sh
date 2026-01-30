#!/bin/bash

echo -e "
       ____  _ _   ____ ___  ___  ____ ___ _   _ 
      | __ )(_) |_/ ___/ _ \\/ _ \| __ )_ _| \\ | |
      |  _ \\| | __\\___ \\ (_) | | |  _ \\| ||  \\| |
      | |_) | | |_ ___) \\__, | |_| |_) | || |\\  |
      |____/|_|\\__|____/  /_/ \\___/____/___|_| \\_|
                                                  
            B I T C O I N   $ C R I P T 
"


echo -e "\n"

for i in {1..100}; do
    sleep 0.01
    echo -ne "\rLoading data: $i%"  # Mueve el cursor al inicio de la línea
done

echo -e "\nBTC."


echo "Getting the last 10 transactions Blockchain..."

# Obtener el hash del último bloque
latest_block_json=$(curl -s https://blockchain.info/latestblock)
block_hash=$(echo "$latest_block_json" | grep -o '"hash":"[^"]*"' | head -4 | cut -d':' -f2 | tr -d '"')

echo "Last transaction: $block_hash"

# Obtener el JSON del bloque
block_json=$(curl -s https://blockchain.info/rawblock/$block_hash)

# Extraer las primeras 10 transacciones
echo -e "\nLast 10 transactions:"

# Separar transacciones
echo "$block_json" | tr '{' '\n' | grep '"hash":"' | head -10 | while read -r tx; do
    txid=$(echo "$tx" | grep -o '"hash":"[^"]*"' | cut -d':' -f2 | tr -d '"')
    time=$(echo "$tx" | grep -o '"time":[0-9]*' | cut -d':' -f2)
    btc_total=$(echo "$tx" | grep -o '"value":[0-9]*' | cut -d':' -f2 | awk '{s+=$1} END {printf "%.8f", s/100000000}')

    # Convertir el timestamp a fecha legible (requiere GNU date)
    if date --version >/dev/null 2>&1; then
        readable_time=$(date -d @"$time" "+%Y-%m-%d %H:%M:%S")
    else
        readable_time="(Fecha no disponible)"
    fi

    echo -e "Fecha: $readable_time\nTXID: $txid\nTotal Enviado: $btc_total BTC\n"
done

