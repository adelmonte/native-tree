#!/bin/bash
# Called for each ACPI event: its kind, the device, and two numbers.
# acpi_listen shows what your machine sends. This only writes it to the log;
# put your own commands in.

case $1 in
  button/power) logger -t acpid "power button" ;;
  button/sleep) logger -t acpid "sleep button" ;;
  button/lid) logger -t acpid "lid: $3" ;;
  ac_adapter)
    if [[ $4 == 00000001 ]]; then
      logger -t acpid "on mains power"
    else
      logger -t acpid "on battery"
    fi
    ;;
  *) logger -t acpid "$*" ;;
esac
