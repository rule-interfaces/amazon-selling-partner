public import Amazon_Selling_Partner_Listings_Items

extension Amazon.SellingPartner.ListingsItems.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ListingsItems.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ListingsItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ListingsItems.API.router)
    }
}
