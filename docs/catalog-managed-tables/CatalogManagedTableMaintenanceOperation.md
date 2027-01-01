# CatalogManagedTableMaintenanceOperation

## <span id="ALLOWED_OPERATIONS_PROPERTY"> delta.clientMaintenanceOperations { #delta.clientMaintenanceOperations }

`delta.clientMaintenanceOperations` is a table storage property with a comma-separated list of the catalog-permitted maintenance operations for [Catalog-Managed Tables](index.md).

??? info "Table Storage Properties"
    Table Storage Properties are available as the `properties` collection of the `CatalogStorageFormat` ([Spark SQL]({{ book.spark_sql }}/CatalogStorageFormat/#properties)) of `CatalogTable`s ([Spark SQL]({{ book.spark_sql }}/CatalogTable/#storage)).

Used when:

* `DeltaErrorsBase` is requested to [checkCatalogManagedTableOperationAllowed](../DeltaErrorsBase.md#checkCatalogManagedTableOperationAllowed)
* `UCDeltaCatalogClientImpl` is requested to [toV1Table](UCDeltaCatalogClientImpl.md#toV1Table)
