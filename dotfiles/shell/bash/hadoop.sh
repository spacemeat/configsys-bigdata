# hadoop — export HADOOP_HOME and put bin/sbin on PATH (configsys tarball install).
# hadoop's scripts also need JAVA_HOME set to your JDK — set that yourself if unset.
_hd=$(configsys location hadoop 2>/dev/null)
if [ -n "$_hd" ] && [ -d "$_hd/bin" ]; then
    export HADOOP_HOME="$_hd"
    export PATH="$HADOOP_HOME/bin:$HADOOP_HOME/sbin:$PATH"
fi
unset _hd
