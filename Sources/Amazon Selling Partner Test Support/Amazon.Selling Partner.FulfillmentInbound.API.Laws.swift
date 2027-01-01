public import Amazon_Selling_Partner_Fulfillment_Inbound

extension Amazon.`Selling Partner`.FulfillmentInbound.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FulfillmentInbound.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FulfillmentInbound.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FulfillmentInbound.API.router)
    }
}
