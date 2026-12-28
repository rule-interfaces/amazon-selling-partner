public import Amazon_Selling_Partner_Promotions

extension Amazon.SellingPartner.Promotions.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Promotions.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Promotions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Promotions.API.router)
    }
}
