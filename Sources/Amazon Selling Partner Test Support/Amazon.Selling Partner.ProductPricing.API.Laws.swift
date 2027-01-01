public import Amazon_Selling_Partner_Product_Pricing

extension Amazon.`Selling Partner`.ProductPricing.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ProductPricing.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ProductPricing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ProductPricing.API.router)
    }
}
