public import Amazon_Selling_Partner_Fulfillment_Outbound

extension Amazon.SellingPartner.FulfillmentOutbound.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FulfillmentOutbound.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FulfillmentOutbound.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FulfillmentOutbound.API.router)
    }
}
