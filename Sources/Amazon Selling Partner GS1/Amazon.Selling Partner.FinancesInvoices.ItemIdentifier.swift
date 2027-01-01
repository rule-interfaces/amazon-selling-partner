#if GS1
    public import Amazon_Selling_Partner_Finances_Invoices
    public import GS1_General_Specifications_Standard

    extension Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier {
        public var gtin: GS1.GeneralSpecificationsStandard.GTIN? {
            .init(itemIdentifierValue, as: itemIdentifierName.description)
        }
    }
#endif
