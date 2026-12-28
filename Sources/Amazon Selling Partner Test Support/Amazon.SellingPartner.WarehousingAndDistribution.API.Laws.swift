public import Amazon_Selling_Partner_Warehousing_and_Distribution

extension Amazon.SellingPartner.WarehousingAndDistribution.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.WarehousingAndDistribution.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.WarehousingAndDistribution.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.WarehousingAndDistribution.API.router)
    }
}
