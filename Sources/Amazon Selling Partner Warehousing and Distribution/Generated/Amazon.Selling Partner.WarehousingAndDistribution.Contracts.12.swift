public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct InboundOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public var inboundOrders: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundOrders {
    public func create(
        originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity],
        externalReferenceId: String? = nil,
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundPreferences? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrderReference {
        try await self.contract.inboundOrders.create(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Create(
                originAddress: originAddress,
                packagesToInbound: packagesToInbound,
                externalReferenceId: externalReferenceId,
                preferences: preferences
            )
        ).body
    }

    public func createReply(
        originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity],
        externalReferenceId: String? = nil,
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundPreferences? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.CreateHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrderReference>
    {
        try await self.contract.inboundOrders.create(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Create(
                originAddress: originAddress,
                packagesToInbound: packagesToInbound,
                externalReferenceId: externalReferenceId,
                preferences: preferences
            )
        )
    }
}
