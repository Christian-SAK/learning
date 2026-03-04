#!user/bin/env bash

mkdir -p mon_projet/{src,tests,docs,config}
touch mon_projet/{src/{main,utils}.sh,tests/test_main.sh,docs/README.md,config/config.env}
chmod +x mon_projet/{src/main.sh,src/utils.sh,tests/test_main.sh}
ls -R mon_projet
