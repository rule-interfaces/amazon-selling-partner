public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct InboundEligibility: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public var inboundEligibility: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundEligibility { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundEligibility {
    public func check(
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility {
        try await self.contract.inboundEligibility.check(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check(packagesToInbound: packagesToInbound)).body
    }

    public func checkReply(
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Reply.CheckHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.InboundEligibility>
    {
        try await self.contract.inboundEligibility.check(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Request.Check(packagesToInbound: packagesToInbound))
    }
}
