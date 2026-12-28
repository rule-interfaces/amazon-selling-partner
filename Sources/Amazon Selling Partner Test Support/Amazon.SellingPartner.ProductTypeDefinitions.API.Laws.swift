public import Amazon_Selling_Partner_Product_Type_Definitions

extension Amazon.SellingPartner.ProductTypeDefinitions.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ProductTypeDefinitions.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ProductTypeDefinitions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ProductTypeDefinitions.API.router)
    }
}
