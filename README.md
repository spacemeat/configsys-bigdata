# configsys-bigdata

A [configsys](https://github.com/spacemeat/configsys) **data plugin** that adds the **Apache
Hadoop big-data ecosystem** — components that aren't distro-packaged and don't belong in base
routes: they're JVM-based Apache release tarballs, interdependent, and each needs a JDK plus
`HADOOP_HOME`/`HIVE_HOME`/… to function.

It ships **no Python code** (the built-in `tarball`/`sdkman`/`glue` drivers do the work). Its shell
glue (`glue/shell/bash/`) is sourced by your shell, so it counts as command-carrying data: after
`configsys plugin sync`, run `configsys plugin trust configsys-bigdata` before the glue installs.

## Components

| component | method | notes |
|-----------|--------|-------|
| `hadoop`  | tarball (archive.apache.org) | HDFS + YARN + MapReduce; `requires: jdk` |
| `hive`    | tarball | `requires: hadoop` (needs `HADOOP_HOME`) |
| `hbase`   | tarball | `requires: hadoop` |
| `sqoop`   | tarball | **retired** (Apache Attic, last release 1.4.7); `requires: hadoop` |
| `spark`   | sdkman  | moved here from base routes |
| `flink`   | sdkman  | moved here from base routes |

The tarball tools unpack under a scoped dir and a shell **glue** exports `<TOOL>_HOME` + adds
`bin/` to `PATH`, so the tools find each other and the JDK.

> **This installs the distributions, not a running cluster.** Site configuration
> (`core-site.xml`, `hdfs-site.xml`, `hive-site.xml`, …), formatting HDFS, and starting daemons
> are left to you — configsys puts the bits in place and on `PATH`.

## Use

```
configsys plugin add github:spacemeat/configsys-bigdata --local   # or in a primary plugin
configsys plugin sync
configsys install hadoop hive        # etc.
```

Versions are pinned to permanent `archive.apache.org` URLs (so older releases don't 404 as new
ones ship); bump them here as the projects release.
