public import Amazon_Selling_Partner_Replenishment_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Replenishment.Path.Offers {
    public struct Search: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path.Offers {
    public var search: Amazon.SellingPartner.Replenishment.Path.Offers.Search { .init(contract: contract) }
}

extension Amazon.SellingPartner.Replenishment.Path.Offers.Search {
    public func callAsFunction(
        pagination: Amazon.SellingPartner.Replenishment.ListOffersRequestPagination,
        filters: Amazon.SellingPartner.Replenishment.ListOffersRequestFilters,
        sort: Amazon.SellingPartner.Replenishment.ListOffersRequestSort? = nil
    ) async throws(Amazon.SellingPartner.Replenishment.Failure) -> Amazon.SellingPartner.Replenishment.ListOffersResponse {
        try await self.contract.offers.search(AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort)).body
    }

    public func reply(
        pagination: Amazon.SellingPartner.Replenishment.ListOffersRequestPagination,
        filters: Amazon.SellingPartner.Replenishment.ListOffersRequestFilters,
        sort: Amazon.SellingPartner.Replenishment.ListOffersRequestSort? = nil
    ) async throws(Amazon.SellingPartner.Replenishment.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.Replenishment.ListOffersResponse>
    {
        try await self.contract.offers.search(AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.RequestValues.CallAsFunction(pagination: pagination, filters: filters, sort: sort))
    }
}
