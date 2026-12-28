public import Amazon_Selling_Partner_Reports

extension Amazon.SellingPartner.Reports.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Reports.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Reports.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Reports.API.router)
    }
}
