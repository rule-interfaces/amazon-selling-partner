public import Amazon_Selling_Partner_Listings_Items_V2020

extension Amazon.`Selling Partner`.ListingsItemsV2020.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ListingsItemsV2020.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ListingsItemsV2020.API.router)
    }
}
