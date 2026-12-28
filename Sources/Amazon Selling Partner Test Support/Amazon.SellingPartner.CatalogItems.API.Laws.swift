public import Amazon_Selling_Partner_Catalog_Items

extension Amazon.SellingPartner.CatalogItems.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.CatalogItems.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.CatalogItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.CatalogItems.API.router)
    }
}
