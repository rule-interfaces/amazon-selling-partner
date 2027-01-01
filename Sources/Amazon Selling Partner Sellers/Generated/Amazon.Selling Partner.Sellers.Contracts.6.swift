public import Amazon_Selling_Partner_Sellers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Sellers.Path {
    public struct Account: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API
    }
}

extension Amazon.`Selling Partner`.Sellers.Path {
    public var account: Amazon.`Selling Partner`.Sellers.Path.Account { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Sellers.Path.Account {
    public func get() async throws(Amazon.`Selling Partner`.Sellers.Failure) -> Amazon.`Selling Partner`.Sellers.GetAccountResponse { try await self.contract.account.get().body }

    public func getReply() async throws(Amazon.`Selling Partner`.Sellers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSellersContracts.API.Account.Reply.GetHeaders, Amazon.`Selling Partner`.Sellers.GetAccountResponse>
    {
        try await self.contract.account.get()
    }
}
