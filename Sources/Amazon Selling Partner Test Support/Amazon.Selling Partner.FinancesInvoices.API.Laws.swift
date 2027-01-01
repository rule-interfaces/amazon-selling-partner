public import Amazon_Selling_Partner_Finances_Invoices

extension Amazon.`Selling Partner`.FinancesInvoices.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FinancesInvoices.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FinancesInvoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FinancesInvoices.API.router)
    }
}
