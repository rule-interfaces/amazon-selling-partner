public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct OutboundOrder: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public func outboundOrder(_ orderId: String) -> Amazon.SellingPartner.WarehousingAndDistribution.Path.OutboundOrder { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.OutboundOrder {
    public func get() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder {
        try await self.contract.outboundOrders.get(orderId: self.orderId).body
    }

    public func update(
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus,
        outboundShipments: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundShipment],
        confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eligiblePackagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        eligibleProductsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        executionErrors: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundExecutionError]? = nil,
        orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        shippedOutboundPackages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        shippedOutboundProducts: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrderReference {
        try await self.contract.outboundOrders.update(
            orderId: self.orderId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update(
                orderId: orderId,
                orderStatus: orderStatus,
                outboundShipments: outboundShipments,
                confirmedOn: confirmedOn,
                createdAt: createdAt,
                eligiblePackagesToOutbound: eligiblePackagesToOutbound,
                eligibleProductsToOutbound: eligibleProductsToOutbound,
                executionErrors: executionErrors,
                orderPreferences: orderPreferences,
                packagesToOutbound: packagesToOutbound,
                productsToOutbound: productsToOutbound,
                shippedOutboundPackages: shippedOutboundPackages,
                shippedOutboundProducts: shippedOutboundProducts,
                updatedAt: updatedAt
            )
        ).body
    }

    public func confirm() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> JSON { try await self.contract.outboundOrders.confirm(orderId: self.orderId).body }

    public func getReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders, Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder>
    {
        try await self.contract.outboundOrders.get(orderId: self.orderId)
    }

    public func updateReply(
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus,
        outboundShipments: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundShipment],
        confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eligiblePackagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        eligibleProductsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        executionErrors: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundExecutionError]? = nil,
        orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        shippedOutboundPackages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        shippedOutboundProducts: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders, Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrderReference>
    {
        try await self.contract.outboundOrders.update(
            orderId: self.orderId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update(
                orderId: orderId,
                orderStatus: orderStatus,
                outboundShipments: outboundShipments,
                confirmedOn: confirmedOn,
                createdAt: createdAt,
                eligiblePackagesToOutbound: eligiblePackagesToOutbound,
                eligibleProductsToOutbound: eligibleProductsToOutbound,
                executionErrors: executionErrors,
                orderPreferences: orderPreferences,
                packagesToOutbound: packagesToOutbound,
                productsToOutbound: productsToOutbound,
                shippedOutboundPackages: shippedOutboundPackages,
                shippedOutboundProducts: shippedOutboundProducts,
                updatedAt: updatedAt
            )
        )
    }

    public func confirmReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders, JSON>
    {
        try await self.contract.outboundOrders.confirm(orderId: self.orderId)
    }
}
