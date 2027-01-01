public import Amazon_Selling_Partner_Messaging_V1

extension Amazon.`Selling Partner`.MessagingV1.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.MessagingV1.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.MessagingV1.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.MessagingV1.API.router)
    }
}
