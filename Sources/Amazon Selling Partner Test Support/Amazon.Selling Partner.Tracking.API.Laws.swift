public import Amazon_Selling_Partner_Tracking

extension Amazon.`Selling Partner`.Tracking.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Tracking.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Tracking.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Tracking.API.router)
    }
}
