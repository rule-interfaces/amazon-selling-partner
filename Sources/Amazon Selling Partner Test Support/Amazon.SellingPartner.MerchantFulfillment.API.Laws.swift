public import Amazon_Selling_Partner_Merchant_Fulfillment

extension Amazon.SellingPartner.MerchantFulfillment.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.MerchantFulfillment.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.MerchantFulfillment.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.MerchantFulfillment.API.router)
    }
}
