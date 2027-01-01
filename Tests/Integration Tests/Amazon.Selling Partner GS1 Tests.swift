#if GS1
    import Amazon_Selling_Partner_Catalog_Items
    import Amazon_Selling_Partner_Catalog_Items_V2020
    import Amazon_Selling_Partner_Finances_Invoices
    import Amazon_Selling_Partner_GS1
    import Amazon_Selling_Partner_Vendor_Shipments
    import Testing

    @Suite struct `Amazon.Selling Partner GS1 Tests` {}

    extension `Amazon.Selling Partner GS1 Tests` {
        @Test(
            arguments: [
                ("EAN", "4006381333931", "4006381333931"), ("UPC", "036000291452", "036000291452"), ("ISBN", "9780306406157", "9780306406157"),
                ("ISBN", "0306406152", nil), ("EAN", "4006381333932", nil), ("MINSAN", "4006381333931", nil),
            ] as [(String, String, String?)]
        )
        func `an identifier of an item is a GTIN where its type says so and its digits hold`(kind: String, text: String, gtin: String?) {
            let item = Amazon.`Selling Partner`.CatalogItems.ItemIdentifier(identifierType: kind, identifier: text)

            #expect(item.gtin?.value == gtin)
            #expect(item.identifier == text)
        }

        @Test
        func `an identifier of an item in the 2020 catalog is a GTIN where its type says so`() {
            #expect(Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier(identifierType: "EAN", identifier: "4006381333931").gtin?.value == "4006381333931")
            #expect(Amazon.`Selling Partner`.CatalogItemsV2020.ItemIdentifier(identifierType: "ASIN", identifier: "B000000000").gtin == nil)
        }

        @Test
        func `an identifier of an invoice line is a GTIN, and an ASIN is none`() {
            #expect(Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier(itemIdentifierName: .ean, itemIdentifierValue: "4006381333931").gtin != nil)
            #expect(Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier(itemIdentifierName: .asin, itemIdentifierValue: "B000000000").gtin == nil)
        }

        @Test(arguments: ["00340123450000000000", "340123450000000000"])
        func `a container has its SSCC, with or without the application identifier`(text: String) {
            let container = Amazon.`Selling Partner`.VendorShipments.ContainerIdentification(
                containerIdentificationType: .sscc,
                containerIdentificationNumber: text
            )

            #expect(container.sscc?.value == "340123450000000000")
            #expect(container.gtin == nil)
        }
    }
#endif
