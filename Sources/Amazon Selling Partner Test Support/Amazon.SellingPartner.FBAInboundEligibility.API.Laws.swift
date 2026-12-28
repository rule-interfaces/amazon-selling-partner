public import Amazon_Selling_Partner_FBA_Inbound_Eligibility

extension Amazon.SellingPartner.FBAInboundEligibility.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FBAInboundEligibility.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FBAInboundEligibility.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FBAInboundEligibility.API.router)
    }
}
