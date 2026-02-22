#!/bin/bash

set -x 

# Wallet
WALLET="<wallet>/<miner>"

# Password
PASSWORD=""

# Miner version
VERSION="1.23.1"

# Coin
COIN="quai"

# Algorithm
ALGO="kawpow"

# Endpoint - kryptex.com
ENDPOINT="stratum+ssl://quai-kawpow-us.kryptex.network:8043"

# Clock speeds
GPU_CLOCK_SPEED="1150"
MEM_CLOCK_SPEED=

# Offset values override clock speeds
GPU_CLOCK_OFFSET=
MEM_CLOCK_OFFSET="1400"

# Power limit in watts
POWER_LIMIT=

# Path to Rigel binary
RIGEL_BIN="./rigel-${VERSION}-linux/rigel"

if [ "$GPU_CLOCK_OFFSET" ]; then
	if [ "$MEM_CLOCK_OFFSET" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET --mclock $MEM_CLOCK_OFFSET
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET --mclock $MEM_CLOCK_OFFSET
			fi
		fi
	elif [ "$MEM_CLOCK_SPEED" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET --lock-mclock $MEM_CLOCK_SPEED --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET --lock-mclock $MEM_CLOCK_SPEED --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET --lock-mclock $MEM_CLOCK_SPEED
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET --lock-mclock $MEM_CLOCK_SPEED
			fi
		fi
	else
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --cclock $GPU_CLOCK_OFFSET
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --cclock $GPU_CLOCK_OFFSET
			fi
		fi
	fi
elif [ "$GPU_CLOCK_SPEED" ]; then 
	if [ "$MEM_CLOCK_OFFSET" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED --mclock $MEM_CLOCK_OFFSET
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED --mclock $MEM_CLOCK_OFFSET
			fi
		fi
	elif [ "$MEM_CLOCK_SPEED" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED --lock-mclock $MEM_CLOCK_SPEED --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED --lock-mclock $MEM_CLOCK_SPEED --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED --lock-mclock $MEM_CLOCK_SPEED
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED --lock-mclock $MEM_CLOCK_SPEED
			fi
		fi
	else
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --lock-cclock $GPU_CLOCK_SPEED
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-cclock $GPU_CLOCK_SPEED
			fi
		fi
	fi
else
	if [ "$MEM_CLOCK_OFFSET" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --mclock $MEM_CLOCK_OFFSET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --mclock $MEM_CLOCK_OFFSET
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --mclock $MEM_CLOCK_OFFSET
			fi
		fi
	elif [ "$MEM_CLOCK_SPEED" ]; then
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD  --lock-mclock $MEM_CLOCK_SPEED
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --lock-mclock $MEM_CLOCK_SPEED
			fi
		fi
	else
		if [ "$POWER_LIMIT" ]; then
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD --pl $POWER_LIMIT
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET --pl $POWER_LIMIT
			fi
		else
			if [ "$PASSWORD" ]; then
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET -p $PASSWORD
			else
				$RIGEL_BIN -a $ALGO --coin $COIN -o $ENDPOINT -u $WALLET 
			fi
		fi
	fi
fi
