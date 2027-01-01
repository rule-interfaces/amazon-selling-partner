public import Amazon_Selling_Partner_Orders

extension Amazon.`Selling Partner`.Orders.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Orders.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Orders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Orders.API.router)
    }
}
