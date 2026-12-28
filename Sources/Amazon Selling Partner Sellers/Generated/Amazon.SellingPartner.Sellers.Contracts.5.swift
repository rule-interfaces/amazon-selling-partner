public import Amazon_Selling_Partner_Sellers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Sellers.Path {
    public struct MarketplaceParticipations: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API
    }
}

extension Amazon.SellingPartner.Sellers.Path {
    public var marketplaceParticipations: Amazon.SellingPartner.Sellers.Path.MarketplaceParticipations { .init(contract: contract) }
}

extension Amazon.SellingPartner.Sellers.Path.MarketplaceParticipations {
    public func list() async throws(Amazon.SellingPartner.Sellers.Failure) -> Amazon.SellingPartner.Sellers.GetMarketplaceParticipationsResponse {
        try await self.contract.marketplaceParticipations.list().body
    }

    public func listReply() async throws(Amazon.SellingPartner.Sellers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.Reply.ListHeaders, Amazon.SellingPartner.Sellers.GetMarketplaceParticipationsResponse>
    {
        try await self.contract.marketplaceParticipations.list()
    }
}
