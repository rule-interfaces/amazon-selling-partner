public import Amazon_Selling_Partner_Product_Pricing

extension Amazon.SellingPartner.ProductPricing.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ProductPricing.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ProductPricing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ProductPricing.API.router)
    }
}
