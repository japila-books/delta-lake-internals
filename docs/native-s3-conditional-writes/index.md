---
status: new_350
---

# Native S3 Conditional Writes

**Native S3 Conditional Writes** feature lets the [Delta Spark Connector](../spark-connector/index.md) to use [Amazon S3 conditional writes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/conditional-writes.html) (`put-if-absent`) to safely coordinate concurrent commits across multiple drivers (with no dependency on [Amazon DynamoDB](https://aws.amazon.com/dynamodb/)). The feature requires a Hadoop 3.4.2+ runtime with matching `hadoop-aws` (such as Spark 4.2+).

Native S3 Conditional Writes is enabled by default for a supported Hadoop S3A filesystem with conditional creation enabled using [io.delta.storage.S3LogStore](../storage/S3LogStore.md) as the [LogStore](../storage/DelegatingLogStore.md#getDelegate).

??? info "New in Delta Lake 4.5.0"
    Native S3 Conditional Writes is a new feature in Delta Lake 4.5.0.
