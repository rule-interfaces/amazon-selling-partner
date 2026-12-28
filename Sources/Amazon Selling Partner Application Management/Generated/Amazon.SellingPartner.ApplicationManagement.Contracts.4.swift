public import Amazon_Selling_Partner_Application_Management_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ApplicationManagement.Path {
    public struct ClientSecret: Sendable {
        package let contract: AmazonSellingPartnerApplicationManagementContracts.API
    }
}

extension Amazon.SellingPartner.ApplicationManagement.Path {
    public var clientSecret: Amazon.SellingPartner.ApplicationManagement.Path.ClientSecret { .init(contract: contract) }
}

extension Amazon.SellingPartner.ApplicationManagement.Path.ClientSecret {
    public func rotate() async throws(Amazon.SellingPartner.ApplicationManagement.Failure) { _ = try await self.contract.clientSecret.rotate() }

    public func rotateReply() async throws(Amazon.SellingPartner.ApplicationManagement.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.clientSecret.rotate()
    }
}
