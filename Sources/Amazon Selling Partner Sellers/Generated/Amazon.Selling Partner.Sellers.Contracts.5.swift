public import Amazon_Selling_Partner_Sellers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Sellers.Path {
    public struct MarketplaceParticipations: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API
    }
}

extension Amazon.`Selling Partner`.Sellers.Path {
    public var marketplaceParticipations: Amazon.`Selling Partner`.Sellers.Path.MarketplaceParticipations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Sellers.Path.MarketplaceParticipations {
    public func list() async throws(Amazon.`Selling Partner`.Sellers.Failure) -> Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse {
        try await self.contract.marketplaceParticipations.list().body
    }

    public func listReply() async throws(Amazon.`Selling Partner`.Sellers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders, Amazon.`Selling Partner`.Sellers.GetMarketplaceParticipationsResponse>
    {
        try await self.contract.marketplaceParticipations.list()
    }
}
