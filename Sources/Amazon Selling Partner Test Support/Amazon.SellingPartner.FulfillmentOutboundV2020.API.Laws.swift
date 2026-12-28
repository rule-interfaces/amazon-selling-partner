public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020

extension Amazon.SellingPartner.FulfillmentOutboundV2020.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FulfillmentOutboundV2020.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FulfillmentOutboundV2020.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FulfillmentOutboundV2020.API.router)
    }
}
