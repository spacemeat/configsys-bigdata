# sqoop — export SQOOP_HOME and put bin on PATH. Needs HADOOP_HOME (from the hadoop glue); drop
# your JDBC driver jars into $SQOOP_HOME/lib by hand (none are bundled).
_sq=$(configsys location sqoop 2>/dev/null)
if [ -n "$_sq" ] && [ -d "$_sq/bin" ]; then
    export SQOOP_HOME="$_sq"
    export PATH="$SQOOP_HOME/bin:$PATH"
fi
unset _sq
