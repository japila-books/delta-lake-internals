# S3LogStore

`S3LogStore` is a [BaseS3LogStore](BaseS3LogStore.md).

## Checks S3 Native Write Capabilities { #isSupported }

```java
boolean isSupported(
  FileSystem fs,
  Path path)
```

`isSupported`...FIXME

---

`isSupported` is used when:

* `S3LogStore` is requested to [write actions to a DeltaLog](#write)
* `S3ConditionalWrite` is requested to [write actions to a DeltaLog](../native-s3-conditional-writes/S3ConditionalWrite.md#write)

## hasNativeWriteCapabilities { #hasNativeWriteCapabilities }

```java
boolean hasNativeWriteCapabilities(
  FileSystem fs,
  Path path)
```

`hasNativeWriteCapabilities` is positive (`true`) when the given `FileSystem` meets all the following requirements:

1. Supports FileSystem Capability API (`hasPathCapability`)
2. Is a `org.apache.hadoop.fs.s3a.S3AFileSystem`
3. Has `fs.option.create.conditional.overwrite` capability
4. Has `fs.s3a.create.header` capability

---

`hasNativeWriteCapabilities` is used when:

* `S3LogStore` is requested to [isSupported](#isSupported)
* `DelegatingLogStore` is requested to [supportsNativeS3](DelegatingLogStore.md#supportsNativeS3)
