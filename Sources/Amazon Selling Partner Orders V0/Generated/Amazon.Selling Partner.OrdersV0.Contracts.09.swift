public import Amazon_Selling_Partner_Orders_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.OrdersV0.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Path {
    public var orders: Amazon.`Selling Partner`.OrdersV0.Path.Orders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Orders {
    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        lastUpdatedAfter: String? = nil,
        lastUpdatedBefore: String? = nil,
        orderStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        fulfillmentChannels: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        paymentMethods: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        buyerEmail: String? = nil,
        sellerOrderId: String? = nil,
        maxResultsPerPage: Int64? = nil,
        easyShipShipmentStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        electronicInvoiceStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        nextToken: String? = nil,
        amazonOrderIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        actualFulfillmentSupplySourceId: String? = nil,
        isIspu: Bool? = nil,
        storeChainStoreId: String? = nil,
        earliestDeliveryDateBefore: String? = nil,
        earliestDeliveryDateAfter: String? = nil,
        latestDeliveryDateBefore: String? = nil,
        latestDeliveryDateAfter: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse {
        try await self.contract.orders.list(
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                orderStatuses: orderStatuses,
                fulfillmentChannels: fulfillmentChannels,
                paymentMethods: paymentMethods,
                buyerEmail: buyerEmail,
                sellerOrderId: sellerOrderId,
                maxResultsPerPage: maxResultsPerPage,
                easyShipShipmentStatuses: easyShipShipmentStatuses,
                electronicInvoiceStatuses: electronicInvoiceStatuses,
                nextToken: nextToken,
                amazonOrderIds: amazonOrderIds,
                actualFulfillmentSupplySourceId: actualFulfillmentSupplySourceId,
                isIspu: isIspu,
                storeChainStoreId: storeChainStoreId,
                earliestDeliveryDateBefore: earliestDeliveryDateBefore,
                earliestDeliveryDateAfter: earliestDeliveryDateAfter,
                latestDeliveryDateBefore: latestDeliveryDateBefore,
                latestDeliveryDateAfter: latestDeliveryDateAfter
            )
        ).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        lastUpdatedAfter: String? = nil,
        lastUpdatedBefore: String? = nil,
        orderStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        fulfillmentChannels: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        paymentMethods: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        buyerEmail: String? = nil,
        sellerOrderId: String? = nil,
        maxResultsPerPage: Int64? = nil,
        easyShipShipmentStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        electronicInvoiceStatuses: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        nextToken: String? = nil,
        amazonOrderIds: Amazon.`Selling Partner`.OrdersV0.Joined<String>? = nil,
        actualFulfillmentSupplySourceId: String? = nil,
        isIspu: Bool? = nil,
        storeChainStoreId: String? = nil,
        earliestDeliveryDateBefore: String? = nil,
        earliestDeliveryDateAfter: String? = nil,
        latestDeliveryDateBefore: String? = nil,
        latestDeliveryDateAfter: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ListHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrdersResponse>
    {
        try await self.contract.orders.list(
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                orderStatuses: orderStatuses,
                fulfillmentChannels: fulfillmentChannels,
                paymentMethods: paymentMethods,
                buyerEmail: buyerEmail,
                sellerOrderId: sellerOrderId,
                maxResultsPerPage: maxResultsPerPage,
                easyShipShipmentStatuses: easyShipShipmentStatuses,
                electronicInvoiceStatuses: electronicInvoiceStatuses,
                nextToken: nextToken,
                amazonOrderIds: amazonOrderIds,
                actualFulfillmentSupplySourceId: actualFulfillmentSupplySourceId,
                isIspu: isIspu,
                storeChainStoreId: storeChainStoreId,
                earliestDeliveryDateBefore: earliestDeliveryDateBefore,
                earliestDeliveryDateAfter: earliestDeliveryDateAfter,
                latestDeliveryDateBefore: latestDeliveryDateBefore,
                latestDeliveryDateAfter: latestDeliveryDateAfter
            )
        )
    }
}
