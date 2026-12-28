public import Amazon_Selling_Partner_Listings_Restrictions

extension Amazon.SellingPartner.ListingsRestrictions.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ListingsRestrictions.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ListingsRestrictions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ListingsRestrictions.API.router)
    }
}
