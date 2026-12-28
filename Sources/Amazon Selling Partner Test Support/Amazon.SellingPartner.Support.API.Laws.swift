public import Amazon_Selling_Partner_Support

extension Amazon.SellingPartner.Support.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Support.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Support.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Support.API.router)
    }
}
