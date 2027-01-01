public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Shipping.Path {
    public struct Account: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.Shipping.Path {
    public var account: Amazon.`Selling Partner`.Shipping.Path.Account { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Shipping.Path.Account {
    public func get() async throws(Amazon.`Selling Partner`.Shipping.Failure) -> Amazon.`Selling Partner`.Shipping.GetAccountResponse { try await self.contract.account.get().body }

    public func getReply() async throws(Amazon.`Selling Partner`.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Account.Reply.GetHeaders, Amazon.`Selling Partner`.Shipping.GetAccountResponse>
    {
        try await self.contract.account.get()
    }
}
