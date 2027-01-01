public import Amazon_Selling_Partner_Transfers

extension Amazon.`Selling Partner`.Transfers.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Transfers.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Transfers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Transfers.API.router)
    }
}
