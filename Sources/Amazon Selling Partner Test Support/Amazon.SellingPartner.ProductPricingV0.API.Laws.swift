public import Amazon_Selling_Partner_Product_Pricing_V0

extension Amazon.SellingPartner.ProductPricingV0.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ProductPricingV0.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ProductPricingV0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ProductPricingV0.API.router)
    }
}
