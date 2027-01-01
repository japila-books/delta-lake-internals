# DelegatingLogStore

`DelegatingLogStore` is the default [LogStore](LogStore.md) that [dynamically resolves the `LogStore` to handle file system operations](#getDelegate) (based on the URI scheme).

`DelegatingLogStore` requires that [io.delta.storage.LogStore](../LogStore.md) is available at runtime.

??? info "Two LogStore classes at play"
    There are two classes with the same name `LogStore`:

    1. Developer-focused [io.delta.storage.LogStore](../LogStore.md)
    2. Internal [org.apache.spark.sql.delta.storage.LogStore](LogStore.md) (that `DelegatingLogStore` implements)

## Creating Instance

`DelegatingLogStore` takes the following to be created:

* <span id="hadoopConf"> `Configuration` ([Apache Hadoop]({{ hadoop.api }}/org/apache/hadoop/conf/Configuration.html))

`DelegatingLogStore` is created when:

* `LogStore` utility is used to [createLogStoreWithClassName](LogStore.md#createLogStoreWithClassName)

## Supported Schemes

Storage Provider | URI Scheme
-|-
 <span id="s3Schemes"> [Amazon S3](https://aws.amazon.com/s3/) | `s3://`, `s3a://`, `s3n://`
 <span id="azureSchemes"> Microsoft Azure | `abfs://`, `abfss://`, `adl://`, `wasb://`, `wasbs://`
 <span id="gsSchemes"> [Google Cloud Storage](https://cloud.google.com/storage) | `gs://`
 <span id="gfsSchemes"> [Tencent Cloud GooseFS](https://www.tencentcloud.com/products/goosefs) | `gfs://`

## Default LogStore { #defaultLogStore }

```scala
defaultLogStore: LogStore
```

`DelegatingLogStore` [creates a LogStore](#createLogStore) (_lazily_) that is used when requested to [schemeBasedLogStore](#schemeBasedLogStore).

??? note "Lazy Value"
    `defaultLogStore` is a Scala **lazy value** to guarantee that the code to initialize it is executed once only (when accessed for the first time) and the computed value never changes afterwards.

## LogStore by Scheme Lookup Table { #schemeToLogStoreMap }

```scala
schemeToLogStoreMap: Map[String, LogStore]
```

`DelegatingLogStore` uses an internal registry of [LogStore](LogStore.md)s by scheme for [reusability](#schemeBasedLogStore).

## Resolve LogStore for Path (URI Scheme) { #getDelegate }

```scala
getDelegate(
  path: Path): LogStore // (1)!
getDelegate(
  path: Path,
  conf: Configuration): LogStore
```

1. Uses the active session's Hadoop `Configuration` if available or this [hadoopConf](#hadoopConf)

`getDelegate` determines the scheme component (of the URI) of the given `path`.

If the scheme is undefined, `getDelegate` returns the [default LogStore](#defaultLogStore).

Otherwise, `getDelegate` checks out whether a custom [LogStore](../LogStore.md) implementation is configured in the active session's `SparkConf`.
`getDelegate` uses a [scheme-specific `spark.delta.logStore.[scheme].impl` configuration property](LogStore.md#logStoreSchemeConfKey) (and accepts keys with and without the `spark.` prefix for backward compatibility).

If no scheme-specific `spark.delta.logStore.[scheme].impl` configuration property is defined, `getDelegate` determines the class name as follows (in order):

1. For a [S3 scheme](#s3Schemes) with [supportsNativeS3](#supportsNativeS3), [io.delta.storage.S3LogStore](S3LogStore.md) is used.
2. [Default `LogStore` for the supported URIs](DelegatingLogStore.md#getDefaultLogStoreClassName).
3. [io.delta.storage.HDFSLogStore](HDFSLogStore.md)

Unless already in this [logStoreMap](#logStoreMap), `getDelegate` [creates the LogStore](#createLogStore) (for the class name).

If the `LogStore` is a [S3SingleDriverLogStore](S3SingleDriverLogStore.md), `getDelegate` logs the following WARN message:

```text
Native S3 conditional writes are unavailable for scheme [scheme];
using S3SingleDriverLogStore, which cannot coordinate concurrent drivers.
Use a supported Hadoop S3A filesystem with conditional creation enabled.
```

`getDelegate` logs the following INFO message:

```text
LogStore [actualLogStoreClassName] is used for scheme [scheme]
```

In the end, `getDelegate` registers the `LogStore` in the [logStoreMap](#logStoreMap) registry for future lookups.

---

`getDelegate` is used when:

* `DelegatingLogStore` is requested to [isPartialWriteVisible](#isPartialWriteVisible), [listFrom](#listFrom), [read](#read), [readAsIterator](#readAsIterator), [resolvePathOnPhysicalStorage](#resolvePathOnPhysicalStorage), [write](#write)

## Default LogStore (Class Name) for Scheme { #getDefaultLogStoreClassName }

```scala
getDefaultLogStoreClassName(
  scheme: String): Option[String]
```

`getDefaultLogStoreClassName` returns the class name of the [LogStore](LogStore.md) for a given `scheme` or `None` for [unsupported URI schemes](#supported-schemes).

URI Scheme | Class Name
-|-
 `s3://`, `s3a://`, `s3n://` | [io.delta.storage.S3SingleDriverLogStore](S3SingleDriverLogStore.md)
 `abfs://`, `abfss://`, `adl://`, `wasb://`, `wasbs://` | `io.delta.storage.AzureLogStore`
 `gs://` | `io.delta.storage.GCSLogStore`
 `gfs://` | `io.delta.storage.GooseFSLogStore`

## Creating LogStore { #createLogStore }

```scala
createLogStore(
  className: String): LogStore
```

`createLogStore` [creates a LogStore](LogStore.md#createLogStoreWithClassName) for the given class name.

`createLogStore` is used when:

* `DelegatingLogStore` is requested to [schemeBasedLogStore](#schemeBasedLogStore) and [defaultLogStore](#defaultLogStore)

## supportsNativeS3 { #supportsNativeS3 }

```scala
supportsNativeS3(
  path: Path,
  conf: Configuration): Boolean
```

`supportsNativeS3` gets the `FileSystem` ([Apache Hadoop]({{ hadoop.api }}/org/apache/hadoop/fs/FileSystem.html)) for the given `path`.

`supportsNativeS3` [checks whether the file system supports native S3 conditional writes](S3LogStore.md#hasNativeWriteCapabilities).

## Logging

Enable `ALL` logging level for `org.apache.spark.sql.delta.storage.DelegatingLogStore` logger to see what happens inside.

Add the following line to `conf/log4j2.properties`:

```text
logger.DelegatingLogStore.name = org.apache.spark.sql.delta.storage.DelegatingLogStore
logger.DelegatingLogStore.level = all
```

Refer to [Logging](../logging.md).
