public import Amazon_Selling_Partner_Sellers

extension Amazon.SellingPartner.Sellers.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Sellers.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Sellers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Sellers.API.router)
    }
}
