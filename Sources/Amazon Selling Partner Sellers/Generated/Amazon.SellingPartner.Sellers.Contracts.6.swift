public import Amazon_Selling_Partner_Sellers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Sellers.Path {
    public struct Account: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API
    }
}

extension Amazon.SellingPartner.Sellers.Path {
    public var account: Amazon.SellingPartner.Sellers.Path.Account { .init(contract: contract) }
}

extension Amazon.SellingPartner.Sellers.Path.Account {
    public func get() async throws(Amazon.SellingPartner.Sellers.Failure) -> Amazon.SellingPartner.Sellers.GetAccountResponse { try await self.contract.account.get().body }

    public func getReply() async throws(Amazon.SellingPartner.Sellers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellersContracts.API.Account.Reply.GetHeaders, Amazon.SellingPartner.Sellers.GetAccountResponse>
    {
        try await self.contract.account.get()
    }
}
