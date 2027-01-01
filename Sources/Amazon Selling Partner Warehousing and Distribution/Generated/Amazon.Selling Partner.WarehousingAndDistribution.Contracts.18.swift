public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct InboundOrder: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public func inboundOrder(_ orderId: String) -> Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundOrder { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundOrder {
    public func get() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrder {
        try await self.contract.inboundOrders.get(orderId: self.orderId).body
    }

    public func update(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update.OrderStatus,
        originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity],
        destinationDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.DestinationDetails? = nil,
        externalReferenceId: String? = nil,
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundPreferences? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) {
        _ = try await self.contract.inboundOrders.update(
            orderId: self.orderId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update(
                createdAt: createdAt,
                orderId: orderId,
                orderStatus: orderStatus,
                originAddress: originAddress,
                packagesToInbound: packagesToInbound,
                destinationDetails: destinationDetails,
                externalReferenceId: externalReferenceId,
                preferences: preferences,
                updatedAt: updatedAt
            )
        )
    }

    public func cancel() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) { _ = try await self.contract.inboundOrders.cancel(orderId: self.orderId) }

    public func confirm() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) { _ = try await self.contract.inboundOrders.confirm(orderId: self.orderId) }

    public func getReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.GetHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.InboundOrder>
    {
        try await self.contract.inboundOrders.get(orderId: self.orderId)
    }

    public func updateReply(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update.OrderStatus,
        originAddress: Amazon.`Selling Partner`.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity],
        destinationDetails: Amazon.`Selling Partner`.WarehousingAndDistribution.DestinationDetails? = nil,
        externalReferenceId: String? = nil,
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.InboundPreferences? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundOrders.update(
            orderId: self.orderId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update(
                createdAt: createdAt,
                orderId: orderId,
                orderStatus: orderStatus,
                originAddress: originAddress,
                packagesToInbound: packagesToInbound,
                destinationDetails: destinationDetails,
                externalReferenceId: externalReferenceId,
                preferences: preferences,
                updatedAt: updatedAt
            )
        )
    }

    public func cancelReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.CancelHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundOrders.cancel(orderId: self.orderId)
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.ConfirmHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundOrders.confirm(orderId: self.orderId)
    }
}
