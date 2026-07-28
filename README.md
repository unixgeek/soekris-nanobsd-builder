# Soekris NanoBSD Builder
This project uses Vagrant to provide a repeatable build process that builds NanoBSD for a Soekris device. This currently builds for a Net5501 device.

## Requirements
- TBD

## Usage
1. Create the virtual machine. This will take some time as updates are installed as part of provisioning.
    ```shell
    ./create-vm.sh 14.4
    ```
2. Prepare the virtual machine by copying these to the console.
       
       echo "root" | pw usermod root -h 0
       echo "PermitRootLogin yes" >> /etc/ssh/sshd_config
       service sshd reload

virsh domifaddr nanobsd-builder
scp -r build-nanobsd.sh setup-environment.sh net5501/ root@192.168.122.229:/root
./setup-environment.sh
./build-nanobsd.sh

3. Copy image to the Soekris device.

       dd if=/usr/obj/nanobsd.net5501/_.disk.image | ssh root@net5501 "sh /root/update" drop sh

4. Reboot Soekris device.

## Updating Project
Reminder to self on how to skim over changes outside of release notes.
* Check src.conf(5) man page.
* Check source code.

      git clone https://github.com/freebsd/freebsd-src
      CURRENT=14.3.0
      NEXT=14.4.0
      git diff release/${CURRENT}..release/${NEXT} share/man/man5/src.conf.5
      git diff release/${CURRENT}..release/${NEXT} tools/tools/nanobsd
      git diff release/${CURRENT}..release/${NEXT} sys/i386/conf/GENERIC
      git checkout release/$CURRENT
      grep '^.It Va WITH' share/man/man5/src.conf.5 | sed 's/^\.It Va //' | sort | uniq > /tmp/current.txt
      git checkout release/$NEW
      grep '^.It Va WITH' share/man/man5/src.conf.5 | sed 's/^\.It Va //' | sort | uniq > /tmp/new.txt
      diff -u /tmp/current.txt /tmp/new.txt

## Open Items
* watchdog
* gpio


vagrant + kvm?
box from qcow2?
