# hive — export HIVE_HOME and put bin on PATH. Needs HADOOP_HOME (from the hadoop glue) + a
# metastore RDBMS at runtime.
_hv=$(configsys location hive 2>/dev/null)
if [ -n "$_hv" ] && [ -d "$_hv/bin" ]; then
    export HIVE_HOME="$_hv"
    export PATH="$HIVE_HOME/bin:$PATH"
fi
unset _hv
