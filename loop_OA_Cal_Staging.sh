#!/bin/bash
# requires the number of loops
if [ -z "$1" ]; then
    echo "Usage: $0 <number_of_loops> <DUT_SERIAL_ID> <DEBUG, STAGING, or DEV>"
    exit 1
fi

# requires the DUT-serial id

if [ -z "$2" ]; then
    echo "Usage: $0 <number_of_loops> <DUT_SERIAL_ID> <DEBUG, STAGING, or DEV>"
    exit 1
fi

# requires the ENV variable

if [ -z "$3" ]; then
    echo "Usage: $0 <number_of_loops> <DUT_SERIAL_ID> <DEBUG, STAGING, or DEV>"
    exit 1
fi

ENV="$3"
TESTER=$(ps aux | grep "$ENV" | awk -F'--config-file=' '{print $1}' | sed -n 's#.* \(/software/.*\.par\).*#\1#p' | sort -u)
CONFIG_FILE=$(ps aux | grep "$ENV" | grep -v "rma" | awk -F'--config-file=' '{print $2}' | awk -F'--env' '{print $1}')


RUNS="$1"
DUT_SERIAL_ID="$2"


echo "Starting $LOOPs iterations for $ENV"

for ((i=1; i<=RUNS; i++))
do
    echo "Run: $i of $RUNS"
    sudo $TESTER \
    --operator=mirandaricardo_automated \
    --config-file=$CONFIG_FILE \
    --env=$ENV \
    --dut-serial=$DUT_SERIAL_ID
done

echo "Loop for $ENV complete."