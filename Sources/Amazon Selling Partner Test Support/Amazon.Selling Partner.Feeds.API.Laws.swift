public import Amazon_Selling_Partner_Feeds

extension Amazon.`Selling Partner`.Feeds.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Feeds.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Feeds.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Feeds.API.router)
    }
}
