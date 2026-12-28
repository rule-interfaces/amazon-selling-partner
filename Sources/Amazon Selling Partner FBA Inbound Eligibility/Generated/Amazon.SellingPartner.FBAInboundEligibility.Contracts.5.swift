public import Amazon_Selling_Partner_FBA_Inbound_Eligibility_Types

extension Amazon.SellingPartner.FBAInboundEligibility.Path {
    public struct Eligibility: Sendable {
        package let contract: AmazonSellingPartnerFBAInboundEligibilityContracts.API
    }
}

extension Amazon.SellingPartner.FBAInboundEligibility.Path {
    public var eligibility: Amazon.SellingPartner.FBAInboundEligibility.Path.Eligibility { .init(contract: contract) }
}
