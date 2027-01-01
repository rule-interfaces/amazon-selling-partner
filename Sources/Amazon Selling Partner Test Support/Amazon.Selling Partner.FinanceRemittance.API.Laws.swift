public import Amazon_Selling_Partner_Finance_Remittance

extension Amazon.`Selling Partner`.FinanceRemittance.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FinanceRemittance.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FinanceRemittance.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FinanceRemittance.API.router)
    }
}
