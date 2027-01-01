public import Amazon_Selling_Partner_Sales_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Sales.Path {
    public struct OrderMetrics: Sendable {
        package let contract: AmazonSellingPartnerSalesContracts.API
    }
}

extension Amazon.`Selling Partner`.Sales.Path {
    public var orderMetrics: Amazon.`Selling Partner`.Sales.Path.OrderMetrics { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Sales.Path.OrderMetrics {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Sales.Joined<String>,
        interval: String,
        granularity: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.Granularity,
        granularityTimeZone: String? = nil,
        buyerType: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.BuyerType? = nil,
        fulfillmentNetwork: String? = nil,
        firstDayOfWeek: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.FirstDayOfWeek? = nil,
        asin: String? = nil,
        sku: String? = nil,
        amazonProgram: String? = nil
    ) async throws(Amazon.`Selling Partner`.Sales.Failure) -> Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse {
        try await self.contract.orderMetrics.list(
            AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                interval: interval,
                granularity: granularity,
                granularityTimeZone: granularityTimeZone,
                buyerType: buyerType,
                fulfillmentNetwork: fulfillmentNetwork,
                firstDayOfWeek: firstDayOfWeek,
                asin: asin,
                sku: sku,
                amazonProgram: amazonProgram
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.Sales.Joined<String>,
        interval: String,
        granularity: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.Granularity,
        granularityTimeZone: String? = nil,
        buyerType: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.BuyerType? = nil,
        fulfillmentNetwork: String? = nil,
        firstDayOfWeek: AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery.FirstDayOfWeek? = nil,
        asin: String? = nil,
        sku: String? = nil,
        amazonProgram: String? = nil
    ) async throws(Amazon.`Selling Partner`.Sales.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSalesContracts.API.OrderMetrics.Reply.ListHeaders, Amazon.`Selling Partner`.Sales.GetOrderMetricsResponse>
    {
        try await self.contract.orderMetrics.list(
            AmazonSellingPartnerSalesContracts.API.OrderMetrics.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                interval: interval,
                granularity: granularity,
                granularityTimeZone: granularityTimeZone,
                buyerType: buyerType,
                fulfillmentNetwork: fulfillmentNetwork,
                firstDayOfWeek: firstDayOfWeek,
                asin: asin,
                sku: sku,
                amazonProgram: amazonProgram
            )
        )
    }
}
