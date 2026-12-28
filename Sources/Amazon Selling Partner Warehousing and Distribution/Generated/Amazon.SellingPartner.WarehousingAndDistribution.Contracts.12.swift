public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct InboundOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public var inboundOrders: Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundOrders { .init(contract: contract) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundOrders {
    public func create(
        originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity],
        externalReferenceId: String? = nil,
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.InboundOrderReference {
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
        originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity],
        externalReferenceId: String? = nil,
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.CreateHeaders, Amazon.SellingPartner.WarehousingAndDistribution.InboundOrderReference>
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
