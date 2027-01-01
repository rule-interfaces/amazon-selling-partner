public import Amazon_Selling_Partner_Fulfillment_Inbound_V0

extension Amazon.`Selling Partner`.FulfillmentInboundV0.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FulfillmentInboundV0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FulfillmentInboundV0.API.router)
    }
}
