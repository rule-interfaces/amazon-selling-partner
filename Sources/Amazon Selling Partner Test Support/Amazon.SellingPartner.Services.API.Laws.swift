public import Amazon_Selling_Partner_Services

extension Amazon.SellingPartner.Services.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Services.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Services.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Services.API.router)
    }
}
