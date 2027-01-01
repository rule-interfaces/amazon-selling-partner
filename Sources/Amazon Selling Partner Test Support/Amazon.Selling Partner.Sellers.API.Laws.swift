public import Amazon_Selling_Partner_Sellers

extension Amazon.`Selling Partner`.Sellers.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Sellers.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Sellers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Sellers.API.router)
    }
}
