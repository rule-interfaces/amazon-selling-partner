public import Amazon_Selling_Partner_Fulfillment_Inbound

extension Amazon.SellingPartner.FulfillmentInbound.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FulfillmentInbound.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FulfillmentInbound.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FulfillmentInbound.API.router)
    }
}
