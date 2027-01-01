# S3SingleDriverLogStore

`S3SingleDriverLogStore` is the default [LogStore](../LogStore.md) for [S3 locations](LogStoreProvider.md#S3_SCHEMES) (based on the scheme `s3://`, `s3a://`, `s3n://`).

??? info "`io.delta.kernel.logStore.[scheme].impl`"
    `io.delta.kernel.logStore.[scheme].impl` can be used to specify the [LogStore](../LogStore.md) implementation for the `scheme`.

`S3SingleDriverLogStore` is a [BaseS3LogStore](BaseS3LogStore.md).

??? warning "Multi-Driver Concurrent Writes"
    `S3SingleDriverLogStore` is a compatibility fallback, not the recommended configuration, used for S3 locations with no [Native S3 Conditional Writes](../native-s3-conditional-writes/index.md).

## Creating Instance

`S3SingleDriverLogStore` takes the following to be created:

* <span id="hadoopConf"> Hadoop [Configuration]({{ hadoop.api }}/org/apache/hadoop/conf/Configuration.html)

## Write Actions to Delta Log { #write }

??? note "LogStore"

    ```java
    void write(
      Path path,
      Iterator<String> actions,
      Boolean overwrite,
      Configuration hadoopConf)
    ```

    `write` is part of the [LogStore](../LogStore.md#write) abstraction.

`write` [writeWithPathLock](BaseS3LogStore.md#writeWithPathLock).
