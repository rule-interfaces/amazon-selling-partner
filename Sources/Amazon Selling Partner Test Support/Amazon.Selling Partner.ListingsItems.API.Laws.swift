public import Amazon_Selling_Partner_Listings_Items

extension Amazon.`Selling Partner`.ListingsItems.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ListingsItems.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ListingsItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ListingsItems.API.router)
    }
}
