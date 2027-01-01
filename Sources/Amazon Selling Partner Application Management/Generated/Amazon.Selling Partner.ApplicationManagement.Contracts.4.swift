public import Amazon_Selling_Partner_Application_Management_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ApplicationManagement.Path {
    public struct ClientSecret: Sendable {
        package let contract: AmazonSellingPartnerApplicationManagementContracts.API
    }
}

extension Amazon.`Selling Partner`.ApplicationManagement.Path {
    public var clientSecret: Amazon.`Selling Partner`.ApplicationManagement.Path.ClientSecret { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ApplicationManagement.Path.ClientSecret {
    public func rotate() async throws(Amazon.`Selling Partner`.ApplicationManagement.Failure) { _ = try await self.contract.clientSecret.rotate() }

    public func rotateReply() async throws(Amazon.`Selling Partner`.ApplicationManagement.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Reply.RotateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.clientSecret.rotate()
    }
}
