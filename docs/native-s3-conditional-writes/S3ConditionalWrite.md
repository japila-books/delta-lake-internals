# S3ConditionalWrite

`S3ConditionalWrite` is a utility that [S3LogStore](../storage/S3LogStore.md#write) uses for [Native S3 Conditional Writes](index.md).

## Write Actions to DeltaLog { #write }

```java
void write(
  FileSystem fs,
  Path path,
  Iterator<String> actions)
```

`write`...FIXME

---

`write` is used when:

* `S3LogStore` is requested to [write actions to DeltaLog](../storage/S3LogStore.md#write)
