public import Amazon_Selling_Partner_Solicitations

extension Amazon.`Selling Partner`.Solicitations.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Solicitations.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Solicitations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Solicitations.API.router)
    }
}
