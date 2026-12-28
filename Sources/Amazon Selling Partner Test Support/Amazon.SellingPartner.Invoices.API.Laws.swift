public import Amazon_Selling_Partner_Invoices

extension Amazon.SellingPartner.Invoices.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Invoices.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Invoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Invoices.API.router)
    }
}
