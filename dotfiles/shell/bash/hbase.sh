# hbase — export HBASE_HOME and put bin on PATH. Runs standalone; set HADOOP_HOME for distributed
# (HDFS) mode.
_hb=$(configsys location hbase 2>/dev/null)
if [ -n "$_hb" ] && [ -d "$_hb/bin" ]; then
    export HBASE_HOME="$_hb"
    export PATH="$HBASE_HOME/bin:$PATH"
fi
unset _hb
