public import Amazon_Selling_Partner_FBA_Inbound_Eligibility

extension Amazon.`Selling Partner`.FBAInboundEligibility.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FBAInboundEligibility.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FBAInboundEligibility.API.router)
    }
}
