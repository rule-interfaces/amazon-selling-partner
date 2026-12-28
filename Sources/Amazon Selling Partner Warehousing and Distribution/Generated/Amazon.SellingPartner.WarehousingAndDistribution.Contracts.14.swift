public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct InboundEligibility: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public var inboundEligibility: Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundEligibility { .init(contract: contract) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundEligibility {
    public func check(
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility {
        try await self.contract.inboundEligibility.check(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check(packagesToInbound: packagesToInbound)).body
    }

    public func checkReply(
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders, Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility>
    {
        try await self.contract.inboundEligibility.check(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check(packagesToInbound: packagesToInbound))
    }
}
