public import Amazon_Selling_Partner_Listings_Restrictions

extension Amazon.`Selling Partner`.ListingsRestrictions.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ListingsRestrictions.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ListingsRestrictions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ListingsRestrictions.API.router)
    }
}
