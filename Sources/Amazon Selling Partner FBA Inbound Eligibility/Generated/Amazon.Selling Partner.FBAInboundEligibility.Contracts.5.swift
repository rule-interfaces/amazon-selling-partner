public import Amazon_Selling_Partner_FBA_Inbound_Eligibility_Types

extension Amazon.`Selling Partner`.FBAInboundEligibility.Path {
    public struct Eligibility: Sendable {
        package let contract: AmazonSellingPartnerFBAInboundEligibilityContracts.API
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.Path {
    public var eligibility: Amazon.`Selling Partner`.FBAInboundEligibility.Path.Eligibility { .init(contract: contract) }
}
