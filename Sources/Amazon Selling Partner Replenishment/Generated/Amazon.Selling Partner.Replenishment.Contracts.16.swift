public import Amazon_Selling_Partner_Replenishment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Replenishment.Path.Offers {
    public struct Search: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path.Offers {
    public var search: Amazon.`Selling Partner`.Replenishment.Path.Offers.Search { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Replenishment.Path.Offers.Search {
    public func callAsFunction(
        pagination: Amazon.`Selling Partner`.Replenishment.ListOffersRequestPagination,
        filters: Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters,
        sort: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure) -> Amazon.`Selling Partner`.Replenishment.ListOffersResponse {
        try await self.contract.offers.search(AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)).body
    }

    public func reply(
        pagination: Amazon.`Selling Partner`.Replenishment.ListOffersRequestPagination,
        filters: Amazon.`Selling Partner`.Replenishment.ListOffersRequestFilters,
        sort: Amazon.`Selling Partner`.Replenishment.ListOffersRequestSort? = nil
    ) async throws(Amazon.`Selling Partner`.Replenishment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Replenishment.ListOffersResponse>
    {
        try await self.contract.offers.search(AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort))
    }
}
