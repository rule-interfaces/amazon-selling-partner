public import Amazon_Selling_Partner_Reports

extension Amazon.`Selling Partner`.Reports.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Reports.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Reports.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Reports.API.router)
    }
}
