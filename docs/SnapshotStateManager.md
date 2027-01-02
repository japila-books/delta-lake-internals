# SnapshotStateManager

## setTransactionsIfKnown { #setTransactionsIfKnown }

```scala
setTransactionsIfKnown: Option[Seq[SetTransaction]]
```

`setTransactionsIfKnown` returns the snapshot's [SetTransaction](./actions/SetTransaction.md) actions only if available without triggering a [state reconstruction](#computedState).

When [spark.databricks.delta.setTransactionsInCrc.useForReads](./configuration-properties/#setTransactionsInCrc.useForReads) configuration property is enabled, `setTransactionsIfKnown` reads `SetTransaction`s from this [checksumOptForState](#checksumOptForState). Otherwise, `setTransactionsIfKnown` reads `SetTransaction`s from this [computedState](#computedState) only if [already computed](#_computedStateTriggered).

??? note "None vs Some(Nil)"
    `setTransactionsIfKnown` can return `None` that means "not cheaply known" (while `Some(Nil)` means "known, and there are none").

---

`setTransactionsIfKnown` is used when:

* `SnapshotStateManager` is requested for the [numOfSetTransactions](#numOfSetTransactions) and [setTransactions](#setTransactions)

## setTransactions { #setTransactions }

```scala
setTransactions: Seq[SetTransaction]
```

`setTransactions` [setTransactionsIfKnown](#setTransactionsIfKnown) or requests this [SnapshotState](#computedState) for the [setTransactions](SnapshotState.md#setTransactions)

---

`setTransactions` is used when:

* `Snapshot` is requested to [computeChecksum](Snapshot.md#computeChecksum) and [nonFileActions](Snapshot.md#nonFileActions)
* `SnapshotStateManager` is requested to [transactions](#transactions)
* `BaseSnapshotActionsProvider` is requested to `load`
* `AMTWriteHelper` is requested to `writeFullMaterialization`
