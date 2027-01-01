#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Catalog_Items
    import Amazon_Selling_Partner_Catalog_Items_V2020
    import Amazon_Selling_Partner_Finances_Invoices
    import Amazon_Selling_Partner_GS1
    import Amazon_Selling_Partner_Vendor_Shipments
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `A barcode of an identifier`() {
            let item = Amazon.`Selling Partner`.CatalogItems.ItemIdentifier(identifierType: "EAN", identifier: "4006381333931")
            let older = Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier(identifierType: "EAN", identifier: "4006381333931")
            let line = Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier(itemIdentifierName: .ean, itemIdentifierValue: "4006381333931")
            let container = Amazon.`Selling Partner`.VendorShipments.ContainerIdentification(
                containerIdentificationType: .sscc,
                containerIdentificationNumber: "00340123450000000000"
            )
            Self.record("Amazon.`Selling Partner`.CatalogItems.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(item.gtin) }
            Self.record("Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(older.gtin) }
            Self.record("Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(line.gtin) }
            Self.record("Amazon.`Selling Partner`.VendorShipments.ContainerIdentification.gtin", expected: 0) { Benchmark.consume(container.gtin) }
            Self.record("Amazon.`Selling Partner`.VendorShipments.ContainerIdentification.sscc", expected: 1) { Benchmark.consume(container.sscc) }
        }
    }
#endif
