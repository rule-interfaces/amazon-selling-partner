public import Amazon_Selling_Partner_Catalog_Items

extension Amazon.`Selling Partner`.CatalogItems.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.CatalogItems.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.CatalogItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.CatalogItems.API.router)
    }
}
