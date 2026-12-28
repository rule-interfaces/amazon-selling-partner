public import Amazon_Selling_Partner_Replenishment

extension Amazon.SellingPartner.Replenishment.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Replenishment.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Replenishment.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Replenishment.API.router)
    }
}
