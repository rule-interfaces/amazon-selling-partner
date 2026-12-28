#if GS1
    public import Amazon_Selling_Partner
    public import Amazon_Selling_Partner_Catalog_Items_V2020
    public import GS1_General_Specifications_Standard

    extension Amazon.SellingPartner.CatalogItemsV2020.ItemIdentifier {
        public var gtin: GS1.GeneralSpecificationsStandard.GTIN? {
            .init(identifier, as: identifierType)
        }
    }
#endif
