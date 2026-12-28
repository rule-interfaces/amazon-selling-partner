public import Amazon_Selling_Partner_Replenishment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Replenishment.Path.Offers.Metrics {
    public struct Search: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path.Offers.Metrics {
    public var search: Amazon.SellingPartner.Replenishment.Path.Offers.Metrics.Search { .init(contract: contract) }
}

extension Amazon.SellingPartner.Replenishment.Path.Offers.Metrics.Search {
    public func callAsFunction(
        pagination: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestPagination,
        filters: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestFilters,
        sort: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestSort? = nil
    ) async throws(Amazon.SellingPartner.Replenishment.Failure) -> Amazon.SellingPartner.Replenishment.ListOfferMetricsResponse {
        try await self.contract.offers.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)
        ).body
    }

    public func reply(
        pagination: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestPagination,
        filters: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestFilters,
        sort: Amazon.SellingPartner.Replenishment.ListOfferMetricsRequestSort? = nil
    ) async throws(Amazon.SellingPartner.Replenishment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Replenishment.ListOfferMetricsResponse>
    {
        try await self.contract.offers.metrics.search(
            AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)
        )
    }
}
