public import Amazon_Selling_Partner_Support

extension Amazon.`Selling Partner`.Support.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Support.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Support.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Support.API.router)
    }
}
