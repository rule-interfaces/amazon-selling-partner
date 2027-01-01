public import Amazon_Selling_Partner_Sales

extension Amazon.`Selling Partner`.Sales.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Sales.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Sales.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Sales.API.router)
    }
}
