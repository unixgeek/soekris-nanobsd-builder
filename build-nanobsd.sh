#!/bin/sh -ex

# Link kernel config.
ln -s /root/net5501/NET5501       /usr/src/sys/i386/conf/NET5501
ln -s /root/net5501/NET5501.hints /usr/src/sys/i386/conf/NET5501.hints

# Build NanoBSD image.
/usr/src/tools/tools/nanobsd/nanobsd.sh -c /root/net5501/net5501.cfg
