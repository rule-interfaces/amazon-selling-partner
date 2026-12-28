public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct InboundOrder: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public func inboundOrder(_ orderId: String) -> Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundOrder { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundOrder {
    public func get() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder {
        try await self.contract.inboundOrders.get(orderId: self.orderId).body
    }

    public func update(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update.OrderStatus,
        originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity],
        destinationDetails: Amazon.SellingPartner.WarehousingAndDistribution.DestinationDetails? = nil,
        externalReferenceId: String? = nil,
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) {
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

    public func cancel() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> JSON { try await self.contract.inboundOrders.cancel(orderId: self.orderId).body }

    public func confirm() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> JSON { try await self.contract.inboundOrders.confirm(orderId: self.orderId).body }

    public func getReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.GetHeaders, Amazon.SellingPartner.WarehousingAndDistribution.InboundOrder>
    {
        try await self.contract.inboundOrders.get(orderId: self.orderId)
    }

    public func updateReply(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Request.Update.OrderStatus,
        originAddress: Amazon.SellingPartner.WarehousingAndDistribution.Address,
        packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity],
        destinationDetails: Amazon.SellingPartner.WarehousingAndDistribution.DestinationDetails? = nil,
        externalReferenceId: String? = nil,
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.InboundPreferences? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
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

    public func cancelReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.CancelHeaders, JSON>
    {
        try await self.contract.inboundOrders.cancel(orderId: self.orderId)
    }

    public func confirmReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Reply.ConfirmHeaders, JSON>
    {
        try await self.contract.inboundOrders.confirm(orderId: self.orderId)
    }
}
