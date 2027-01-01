# AbstractDeltaCatalogClientFactory

`AbstractDeltaCatalogClientFactory` is an [abstraction](#contract) of [AbstractDeltaCatalogClient factories](#implementations).

## Contract

### fromCatalogOptions { #fromCatalogOptions }

```scala
fromCatalogOptions(
  catalogName: String,
  options: util.Map[String, String],
  fallbackLoadTableFunc: Identifier => Table): AbstractDeltaCatalogClient
```

See:

* [UCDeltaCatalogClientImpl](UCDeltaCatalogClientImpl.md#fromCatalogOptions)

Used when:

* `AbstractDeltaCatalogClient` is requested to [fromCatalogOptionsIfEnabled](../AbstractDeltaCatalogClient.md#fromCatalogOptionsIfEnabled)

## Implementations

* [UCDeltaCatalogClientImpl](UCDeltaCatalogClientImpl.md)
