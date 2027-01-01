public import Amazon_Selling_Partner_Notifications

extension Amazon.`Selling Partner`.Notifications.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Notifications.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Notifications.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Notifications.API.router)
    }
}
