public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct OutboundOrder: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public func outboundOrder(_ orderId: String) -> Amazon.`Selling Partner`.WarehousingAndDistribution.Path.OutboundOrder { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.OutboundOrder {
    public func get() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder {
        try await self.contract.outboundOrders.get(orderId: self.orderId).body
    }

    public func update(
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus,
        outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment],
        confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eligiblePackagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        eligibleProductsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        executionErrors: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundExecutionError]? = nil,
        orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        shippedOutboundPackages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        shippedOutboundProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference {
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

    public func confirm() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) { _ = try await self.contract.outboundOrders.confirm(orderId: self.orderId) }

    public func getReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.GetHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrder>
    {
        try await self.contract.outboundOrders.get(orderId: self.orderId)
    }

    public func updateReply(
        orderId: String,
        orderStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Update.OrderStatus,
        outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipment],
        confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eligiblePackagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        eligibleProductsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        executionErrors: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundExecutionError]? = nil,
        orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        shippedOutboundPackages: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        shippedOutboundProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.UpdateHeaders,
            Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference
        >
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

    public func confirmReply() async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ConfirmHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.outboundOrders.confirm(orderId: self.orderId)
    }
}
