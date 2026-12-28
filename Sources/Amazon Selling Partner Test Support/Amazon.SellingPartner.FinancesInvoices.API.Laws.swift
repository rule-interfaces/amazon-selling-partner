public import Amazon_Selling_Partner_Finances_Invoices

extension Amazon.SellingPartner.FinancesInvoices.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FinancesInvoices.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FinancesInvoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FinancesInvoices.API.router)
    }
}
