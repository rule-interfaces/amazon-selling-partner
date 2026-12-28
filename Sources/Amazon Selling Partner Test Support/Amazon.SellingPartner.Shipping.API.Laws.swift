public import Amazon_Selling_Partner_Shipping

extension Amazon.SellingPartner.Shipping.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Shipping.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Shipping.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Shipping.API.router)
    }
}
