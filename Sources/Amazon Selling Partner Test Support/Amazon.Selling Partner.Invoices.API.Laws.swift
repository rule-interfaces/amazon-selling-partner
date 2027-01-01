public import Amazon_Selling_Partner_Invoices

extension Amazon.`Selling Partner`.Invoices.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Invoices.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Invoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Invoices.API.router)
    }
}
