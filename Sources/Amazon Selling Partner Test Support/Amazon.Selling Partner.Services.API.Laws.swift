public import Amazon_Selling_Partner_Services

extension Amazon.`Selling Partner`.Services.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Services.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Services.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Services.API.router)
    }
}
