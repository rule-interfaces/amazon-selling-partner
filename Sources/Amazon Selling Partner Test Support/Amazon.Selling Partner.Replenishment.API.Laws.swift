public import Amazon_Selling_Partner_Replenishment

extension Amazon.`Selling Partner`.Replenishment.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Replenishment.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Replenishment.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Replenishment.API.router)
    }
}
