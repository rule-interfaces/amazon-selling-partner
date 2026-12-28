public import Amazon_Selling_Partner_Finances_V0

extension Amazon.SellingPartner.FinancesV0.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FinancesV0.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FinancesV0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FinancesV0.API.router)
    }
}
