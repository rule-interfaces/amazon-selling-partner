public import Amazon_Selling_Partner_Finance_Remittance

extension Amazon.SellingPartner.FinanceRemittance.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FinanceRemittance.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FinanceRemittance.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FinanceRemittance.API.router)
    }
}
