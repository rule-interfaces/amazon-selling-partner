public import Amazon_Selling_Partner_Replenishment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Replenishment.Path.SellingPartners.Metrics {
    public struct Search: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path.SellingPartners.Metrics {
    public var search: Amazon.`Selling Partner`.Replenishment.Path.SellingPartners.Metrics.Search { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Replenishment.Path.SellingPartners.Metrics.Search {
    public func callAsFunction(
        timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval,
        timePeriodType: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.TimePeriodType,
        marketplaceId: String,
        programTypes: [String],
        aggregationFrequency: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.AggregationFrequency? = nil,
        metrics: [AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.Metrics]? = nil,
        filters: Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure) -> Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse {
        try await self.contract.sellingPartners.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction(
                timeInterval: timeInterval,
                timePeriodType: timePeriodType,
                marketplaceId: marketplaceId,
                programTypes: programTypes,
                aggregationFrequency: aggregationFrequency,
                metrics: metrics,
                filters: filters
            )
        ).body
    }

    public func reply(
        timeInterval: Amazon.`Selling Partner`.Replenishment.TimeInterval,
        timePeriodType: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.TimePeriodType,
        marketplaceId: String,
        programTypes: [String],
        aggregationFrequency: AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.AggregationFrequency? = nil,
        metrics: [AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction.Metrics]? = nil,
        filters: Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsRequestFilters? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.Replenishment.GetSellingPartnerMetricsResponse
        >
    {
        try await self.contract.sellingPartners.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.RequestValues.CallAsFunction(
                timeInterval: timeInterval,
                timePeriodType: timePeriodType,
                marketplaceId: marketplaceId,
                programTypes: programTypes,
                aggregationFrequency: aggregationFrequency,
                metrics: metrics,
                filters: filters
            )
        )
    }
}
