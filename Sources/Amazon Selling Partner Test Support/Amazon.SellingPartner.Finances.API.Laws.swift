public import Amazon_Selling_Partner_Finances

extension Amazon.SellingPartner.Finances.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Finances.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Finances.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Finances.API.router)
    }
}
