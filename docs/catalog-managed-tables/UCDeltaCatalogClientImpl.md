# UCDeltaCatalogClientImpl

`UCDeltaCatalogClientImpl` is a concrete [AbstractDeltaCatalogClient](../AbstractDeltaCatalogClient.md).

## Creating Instance

`UCDeltaCatalogClientImpl` takes the following to be created:

* <span id="catalogName"> Catalog Name
* <span id="ucClient"> `UCDeltaClient`
* <span id="serverSidePlanningEnabled"> `serverSidePlanningEnabled` flag (default: `false`)
* <span id="fallbackLoadTableFunc"> `fallbackLoadTableFunc` handler (default: `UCDeltaCatalogClientImpl.defaultFallbackLoadTableFunc`)

`UCDeltaCatalogClientImpl` is created when:

* `UCDeltaCatalogClientImpl` utility is requested to [fromCatalogOptions](#fromCatalogOptions)

## loadTable { #loadTable }

??? note "AbstractDeltaCatalogClient"

    ```scala
    loadTable(
      ident: Identifier): Table
    ```

    `loadTable` is part of the [AbstractDeltaCatalogClient](../AbstractDeltaCatalogClient.md#loadTable) abstraction.

`loadTable`...FIXME

### toV1Table { #toV1Table }

```scala
toV1Table(
  ident: Identifier,
  info: TableInfo): V1Table
```

`toV1Table`...FIXME

## fromCatalogOptions { #fromCatalogOptions }

??? note "AbstractDeltaCatalogClientFactory"

    ```scala
    fromCatalogOptions(
      catalogName: String,
      options: util.Map[String, String],
      fallbackLoadTableFunc: Identifier => Table): UCDeltaCatalogClientImpl
    ```

    `fromCatalogOptions` is part of the [AbstractDeltaCatalogClientFactory](AbstractDeltaCatalogClientFactory.md#fromCatalogOptions) abstraction.

`fromCatalogOptions`...FIXME
