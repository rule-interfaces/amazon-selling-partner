public import Amazon_Selling_Partner_Fulfillment_Outbound

extension Amazon.`Selling Partner`.FulfillmentOutbound.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FulfillmentOutbound.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FulfillmentOutbound.API.router)
    }
}
