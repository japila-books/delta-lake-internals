---
status: new_350
---

# Native S3 Conditional Writes

**Native S3 Conditional Writes** feature lets the [Delta Spark Connector](../spark-connector/index.md) use [Amazon S3 conditional writes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/conditional-writes.html) (`put-if-absent`) to safely coordinate concurrent commits across multiple drivers (with no dependency on [Amazon DynamoDB](https://aws.amazon.com/dynamodb/)).

??? info "Requires Hadoop 3.4.2 or higher"
    The feature requires a [Hadoop 3.4.2](https://issues.apache.org/jira/browse/HADOOP-19256)+ runtime with matching `hadoop-aws` (such as Spark 4.2+).

Native S3 Conditional Writes is [enabled by default](../storage/DelegatingLogStore.md#getDelegate) for a [supported Hadoop S3A filesystem](../storage/DelegatingLogStore.md#supportsNativeS3) using [S3LogStore](../storage/S3LogStore.md).

??? info "New in Delta Lake 4.5.0"
    Native S3 Conditional Writes is a new feature in Delta Lake 4.5.0.

## Learning Resources

1. [Amazon S3 now supports conditional writes](https://aws.amazon.com/about-aws/whats-new/2024/08/amazon-s3-conditional-writes/)
2. [\[HADOOP-19256\] S3A: Support S3 Conditional Writes](https://issues.apache.org/jira/browse/HADOOP-19256)
