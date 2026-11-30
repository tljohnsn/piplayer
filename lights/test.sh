#!/bin/bash
if [ -f "/boot/tunes.txt" ]; then
    source /boot/tunes.txt
fi
ID=$1
curl -X PUT -d '{"on":true}' http://10.0.2.30/api/$huekey/lights/$ID/state
sleep 1; echo ok
curl -X PUT -d '{"on":false}' http://10.0.2.30/api/$huekey/lights/$ID/state
sleep 1; echo ok
curl -X PUT -d '{"on":true}' http://10.0.2.30/api/$huekey/lights/$ID/state
sleep 1; echo ok
curl -X PUT -d '{"on":false}' http://10.0.2.30/api/$huekey/lights/$ID/state
#For ceramic tree:
#curl -X PUT -d '{"on":true, "bri":254}' http://10.0.2.30/api/$huekey/lights/2/state
