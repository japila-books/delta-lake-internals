# DeltaErrorsBase

## checkCatalogManagedTableOperationAllowed { #checkCatalogManagedTableOperationAllowed }

```scala
checkCatalogManagedTableOperationAllowed(
  operation: String,
  snapshot: SnapshotDescriptor,
  catalogTableOpt: Option[CatalogTable]): Unit
```

`checkCatalogManagedTableOperationAllowed`...FIXME

Operation | Source Command
-|-
 `DATA_CLEANUP`        | [VACUUM](./commands/vacuum/VacuumCommand.md#gc)
 `DATA_REORGANIZATION` | [REORG](./commands/reorg/DeltaReorgTableCommand.md)
 `DATA_REORGANIZATION` | [OPTIMIZE](./commands/optimize/OptimizeTableCommand.md)
 `DATA_REORGANIZATION` | [WriteIntoDelta](./commands/WriteIntoDelta.md#writeAndReturnCommitData)
 `DATA_REORGANIZATION` | [RemoveColumnMappingCommand](./commands/alter/RemoveColumnMappingCommand.md)
 `DATA_REORGANIZATION` | [Auto Compaction](./auto-compaction/index.md)
 `GENERATE_SYMLINK_FORMAT_MANIFEST` | [GenerateSymlinkManifestImpl](./post-commit-hooks/GenerateSymlinkManifest.md)<ul><li>[generateFullManifest](./post-commit-hooks/GenerateSymlinkManifest.md#generateFullManifest)<li>[Execute Post-Commit Hook](./post-commit-hooks/GenerateSymlinkManifest.md#run)</ul>
 `METADATA_CLEANUP` | [MetadataCleanup](./log-cleanup/MetadataCleanup.md)<ul><li>[Clean Up Expired Logs](./log-cleanup/MetadataCleanup.md#cleanUpExpiredLogs)<li>[doLogCleanup](./log-cleanup/MetadataCleanup.md#doLogCleanup)</ul>

## clusteringTablePreviewDisabledException { #clusteringTablePreviewDisabledException }

```scala
clusteringTablePreviewDisabledException(): Throwable
```

`clusteringTablePreviewDisabledException` creates an `UnsupportedOperationException` with the following error message:

```text
A clustered table is currently in preview and is disabled by default.
Please set spark.databricks.delta.clusteredTable.enableClusteringTablePreview to true to enable it.
Note that a clustered table is not recommended for production use (e.g., unsupported incremental clustering).
```

---

`clusteringTablePreviewDisabledException` is used when:

* `ClusteredTableUtilsBase` is requested to [validatePreviewEnabled](liquid-clustering/ClusteredTableUtilsBase.md#validatePreviewEnabled)

## convertToDeltaRowTrackingEnabledWithoutStatsCollection { #convertToDeltaRowTrackingEnabledWithoutStatsCollection }

```scala
convertToDeltaRowTrackingEnabledWithoutStatsCollection: Throwable
```

`convertToDeltaRowTrackingEnabledWithoutStatsCollection` creates a `DeltaIllegalStateException` with the following:

* `errorClass`: `DELTA_CONVERT_TO_DELTA_ROW_TRACKING_WITHOUT_STATS`
* `messageParameters`:
    * [spark.databricks.delta.stats.collect](configuration-properties/index.md#DELTA_COLLECT_STATS)
    * The [default session config key](table-features/TableFeatureProtocolUtils.md#defaultPropertyKey) of [RowTrackingFeature](row-tracking/RowTrackingFeature.md)
    * The [default table property key](table-properties/DeltaConfig.md#defaultTablePropertyKey) of [delta.enableRowTracking](table-properties/DeltaConfigs.md#ROW_TRACKING_ENABLED)

---

`convertToDeltaRowTrackingEnabledWithoutStatsCollection` is used when:

* `RowId` is requested to [checkStatsCollectedIfRowTrackingSupported](row-tracking/RowId.md#checkStatsCollectedIfRowTrackingSupported)

## deltaCannotCreateCatalogManagedTable { #deltaCannotCreateCatalogManagedTable }

```scala
deltaCannotCreateCatalogManagedTable(): Throwable
```

`deltaCannotCreateCatalogManagedTable` creates a `DeltaUnsupportedOperationException` with the following error message:

```text
Creating a catalog-managed table using delta is unsupported.
```

---

`deltaCannotCreateCatalogManagedTable` is used when:

* `CreateDeltaTableCommand` is [executed](./commands/create-table/CreateDeltaTableCommand.md#run)

## modifyAppendOnlyTableException { #modifyAppendOnlyTableException }

```scala
modifyAppendOnlyTableException(
  tableName: String): Throwable
```

`modifyAppendOnlyTableException` creates a `DeltaUnsupportedOperationException` with the following:

* `errorClass`: `DELTA_CANNOT_MODIFY_APPEND_ONLY`
* `messageParameters`:
    * The given `tableName`
    * [delta.appendOnly](table-properties/DeltaConfigs.md#IS_APPEND_ONLY)

---

`modifyAppendOnlyTableException` is used when:

* `DeltaLog` is requested to [assertRemovable](DeltaLog.md#assertRemovable)
