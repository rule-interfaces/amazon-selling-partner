public import Amazon_Selling_Partner_Warehousing_and_Distribution

extension Amazon.`Selling Partner`.WarehousingAndDistribution.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.WarehousingAndDistribution.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.WarehousingAndDistribution.API.router)
    }
}
