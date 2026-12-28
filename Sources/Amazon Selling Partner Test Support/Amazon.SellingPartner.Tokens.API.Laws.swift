public import Amazon_Selling_Partner_Tokens

extension Amazon.SellingPartner.Tokens.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Tokens.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Tokens.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Tokens.API.router)
    }
}
