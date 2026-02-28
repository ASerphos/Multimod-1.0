#!/bin/sh
# Gradle wrapper script

APP_BASE_NAME=${0##*/}
app_path=$0
while [ -h "$app_path" ]; do
    ls_out=$( ls -ld "$app_path" )
    link=${ls_out#*' -> '}
    case $link in
      /*)   app_path=$link ;;
      *)    app_path=${app_path%"${app_path##*/}"}$link ;;
    esac
done
APP_HOME=$( cd "${app_path%"${app_path##*/}"}." && pwd -P ) || exit

CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

# Resolve java command - fall back to PATH if JAVA_HOME is missing or broken
JAVACMD=java
if [ -n "$JAVA_HOME" ]; then
    candidate="$JAVA_HOME/bin/java"
    if [ -x "$candidate" ]; then
        JAVACMD="$candidate"
    fi
fi

case "$( uname )" in
  CYGWIN* | MSYS* | MINGW*)
    APP_HOME=$( cygpath --path --mixed "$APP_HOME" 2>/dev/null || echo "$APP_HOME" )
    CLASSPATH=$( cygpath --path --mixed "$CLASSPATH" 2>/dev/null || echo "$CLASSPATH" )
    ;;
esac

exec "$JAVACMD" \
  -Xmx64m -Xms64m \
  $JAVA_OPTS \
  $GRADLE_OPTS \
  "-Dorg.gradle.appname=$APP_BASE_NAME" \
  -classpath "$CLASSPATH" \
  org.gradle.wrapper.GradleWrapperMain \
  "$@"
