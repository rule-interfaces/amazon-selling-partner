public import Amazon_Selling_Partner_Supply_Sources

extension Amazon.SellingPartner.SupplySources.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.SupplySources.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.SupplySources.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.SupplySources.API.router)
    }
}
