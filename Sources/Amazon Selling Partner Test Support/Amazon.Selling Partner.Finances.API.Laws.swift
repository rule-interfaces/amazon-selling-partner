public import Amazon_Selling_Partner_Finances

extension Amazon.`Selling Partner`.Finances.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Finances.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Finances.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Finances.API.router)
    }
}
