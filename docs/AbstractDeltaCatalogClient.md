# AbstractDeltaCatalogClient

`AbstractDeltaCatalogClient` is an [abstraction](#contract) of [Delta catalog clients](#implementations).

## Contract (Subset)

### tableExists { #tableExists }

```scala
tableExists(
  ident: Identifier): Boolean
```

See:

* [UCDeltaCatalogClientImpl](./catalog-managed-tables/UCDeltaCatalogClientImpl.md#tableExists)

Used when:

* `SupportsPathIdentifier` is requested to [tableExists](SupportsPathIdentifier.md#tableExists)

## Implementations

* [UCDeltaCatalogClientImpl](./catalog-managed-tables/UCDeltaCatalogClientImpl.md)

## fromCatalogOptionsIfEnabled { #fromCatalogOptionsIfEnabled }

```scala
fromCatalogOptionsIfEnabled(
  catalogName: String,
  options: CaseInsensitiveStringMap,
  fallbackLoadTableFunc: Identifier => Table): Option[AbstractDeltaCatalogClient]
```

`fromCatalogOptionsIfEnabled`...FIXME

---

`fromCatalogOptionsIfEnabled` is used when:

* `AbstractDeltaCatalog` is requested to [deltaCatalogClient](AbstractDeltaCatalog.md#deltaCatalogClient)
* `UpdateMetricsHook` is requested to [sendMetricsAsync](./unity-catalog/UpdateMetricsHook.md#sendMetricsAsync)
