public import Amazon_Selling_Partner_Replenishment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Replenishment.Path.Offers.Metrics {
    public struct Search: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path.Offers.Metrics {
    public var search: Amazon.`Selling Partner`.Replenishment.Path.Offers.Metrics.Search { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Replenishment.Path.Offers.Metrics.Search {
    public func callAsFunction(
        pagination: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestPagination,
        filters: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters,
        sort: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure) -> Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse {
        try await self.contract.offers.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)
        ).body
    }

    public func reply(
        pagination: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestPagination,
        filters: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters,
        sort: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse>
    {
        try await self.contract.offers.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)
        )
    }
}
