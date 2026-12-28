public import Amazon_Selling_Partner_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Shipping.Path {
    public struct Account: Sendable {
        package let contract: AmazonSellingPartnerShippingContracts.API
    }
}

extension Amazon.SellingPartner.Shipping.Path {
    public var account: Amazon.SellingPartner.Shipping.Path.Account { .init(contract: contract) }
}

extension Amazon.SellingPartner.Shipping.Path.Account {
    public func get() async throws(Amazon.SellingPartner.Shipping.Failure) -> Amazon.SellingPartner.Shipping.GetAccountResponse { try await self.contract.account.get().body }

    public func getReply() async throws(Amazon.SellingPartner.Shipping.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShippingContracts.API.Account.Reply.GetHeaders, Amazon.SellingPartner.Shipping.GetAccountResponse>
    {
        try await self.contract.account.get()
    }
}
