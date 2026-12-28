public import Amazon_Selling_Partner_Catalog_Items_V2020

extension Amazon.SellingPartner.CatalogItemsV2020.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.CatalogItemsV2020.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.CatalogItemsV2020.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.CatalogItemsV2020.API.router)
    }
}
