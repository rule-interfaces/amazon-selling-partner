public import Amazon_Selling_Partner_Messaging

extension Amazon.`Selling Partner`.Messaging.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Messaging.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Messaging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Messaging.API.router)
    }
}
