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
            let item = Amazon.SellingPartner.CatalogItems.ItemIdentifier(identifierType: "EAN", identifier: "4006381333931")
            let older = Amazon.SellingPartner.CatalogItemsV2020.ItemIdentifier(identifierType: "EAN", identifier: "4006381333931")
            let line = Amazon.SellingPartner.FinancesInvoices.ItemIdentifier(itemIdentifierName: .ean, itemIdentifierValue: "4006381333931")
            let container = Amazon.SellingPartner.VendorShipments.ContainerIdentification(
                containerIdentificationType: .sscc,
                containerIdentificationNumber: "00340123450000000000"
            )
            Self.record("Amazon.SellingPartner.CatalogItems.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(item.gtin) }
            Self.record("Amazon.SellingPartner.CatalogItemsV2020.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(older.gtin) }
            Self.record("Amazon.SellingPartner.FinancesInvoices.ItemIdentifier.gtin", expected: 0) { Benchmark.consume(line.gtin) }
            Self.record("Amazon.SellingPartner.VendorShipments.ContainerIdentification.gtin", expected: 0) { Benchmark.consume(container.gtin) }
            Self.record("Amazon.SellingPartner.VendorShipments.ContainerIdentification.sscc", expected: 1) { Benchmark.consume(container.sscc) }
        }
    }
#endif
