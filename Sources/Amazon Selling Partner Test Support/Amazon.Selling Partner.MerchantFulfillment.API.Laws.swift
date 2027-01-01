public import Amazon_Selling_Partner_Merchant_Fulfillment

extension Amazon.`Selling Partner`.MerchantFulfillment.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.MerchantFulfillment.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.MerchantFulfillment.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.MerchantFulfillment.API.router)
    }
}
