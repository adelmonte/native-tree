#!/bin/sh
jars=/usr/share/java
exec java -cp "$jars/pdftk/pdftk.jar:$jars/bcprov/bcprov.jar:$jars/commons-lang/commons-lang.jar" com.gitlab.pdftk_java.pdftk "$@"
