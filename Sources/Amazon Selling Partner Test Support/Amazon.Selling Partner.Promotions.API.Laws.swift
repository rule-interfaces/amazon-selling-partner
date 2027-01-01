public import Amazon_Selling_Partner_Promotions

extension Amazon.`Selling Partner`.Promotions.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Promotions.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Promotions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Promotions.API.router)
    }
}
