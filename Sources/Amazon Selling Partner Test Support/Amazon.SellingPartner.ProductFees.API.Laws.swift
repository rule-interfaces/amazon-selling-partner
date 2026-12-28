public import Amazon_Selling_Partner_Product_Fees

extension Amazon.SellingPartner.ProductFees.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ProductFees.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ProductFees.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ProductFees.API.router)
    }
}
