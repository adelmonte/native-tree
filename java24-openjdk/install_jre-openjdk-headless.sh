THIS_JRE='java-24-openjdk'

fix_default() {
  if [ ! -x /usr/bin/java ]; then
    /usr/bin/java-default unset
    echo ""
  else
    /usr/bin/java-default get
  fi
}

post_install() {
  default=$(fix_default)
  case ${default} in
    "")
      /usr/bin/java-default set ${THIS_JRE}
      ;;
    ${THIS_JRE})
      # Nothing
      ;;
    *)
      echo "Default Java environment is already set to '${default}'"
      echo "See 'java-default help' to change it"
      ;;
  esac

  if [ ! -f /etc/ssl/certs/java/cacerts ]; then
    /usr/bin/update-ca-trust
  fi
}

post_upgrade() {
  if [ -z "$(fix_default)" ]; then
    /usr/bin/java-default set ${THIS_JRE}
  fi

  if [ ! -f /etc/ssl/certs/java/cacerts ]; then
    /usr/bin/update-ca-trust
  fi
}

pre_remove() {
  default=$(fix_default)
  if [ "x${default}" = "x${THIS_JRE}" ]; then
    /usr/bin/java-default unset
    echo "No Java environment is set as default anymore"
  fi
}
