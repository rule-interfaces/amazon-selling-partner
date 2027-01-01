public import Amazon_Selling_Partner_Tokens

extension Amazon.`Selling Partner`.Tokens.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Tokens.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Tokens.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Tokens.API.router)
    }
}
