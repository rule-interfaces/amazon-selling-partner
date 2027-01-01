public import Amazon_Selling_Partner_Supply_Sources

extension Amazon.`Selling Partner`.SupplySources.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.SupplySources.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.SupplySources.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.SupplySources.API.router)
    }
}
