THIS_JRE='java-17-openjdk'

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

  echo "when you use a non-reparenting window manager,"
  echo "set _JAVA_AWT_WM_NONREPARENTING=1 in /etc/profile.d/jre.sh"
}

post_upgrade() {
  if [ -z "$(fix_default)" ]; then
    /usr/bin/java-default set ${THIS_JRE}
  fi
}
