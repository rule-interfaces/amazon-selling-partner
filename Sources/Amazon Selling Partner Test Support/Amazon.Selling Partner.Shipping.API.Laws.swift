public import Amazon_Selling_Partner_Shipping

extension Amazon.`Selling Partner`.Shipping.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Shipping.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Shipping.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Shipping.API.router)
    }
}
