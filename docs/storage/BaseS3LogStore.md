# BaseS3LogStore

`BaseS3LogStore` is an extension of the [HadoopFileSystemLogStore](HadoopFileSystemLogStore.md) abstraction for [Amazon S3 LogStores](#implementations).

## Creating Instance

`BaseS3LogStore` takes the following to be created:

* <span id="hadoopConf"> Hadoop `Configuration` ([Apache Hadoop]({{ hadoop.api }}/org/apache/hadoop/conf/Configuration.html))

??? note "Abstract Class"
    `BaseS3LogStore` is an abstract class and cannot be created directly.
    It is created indirectly for the [concrete BaseS3LogStores](#implementations).

## Implementations

* [S3LogStore](S3LogStore.md)
* [S3SingleDriverLogStore](S3SingleDriverLogStore.md)
