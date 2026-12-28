public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Notifications.Path {
    public struct Destinations: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
    }
}

extension Amazon.SellingPartner.Notifications.Path {
    public var destinations: Amazon.SellingPartner.Notifications.Path.Destinations { .init(contract: contract) }
}

extension Amazon.SellingPartner.Notifications.Path.Destinations {
    public func list() async throws(Amazon.SellingPartner.Notifications.Failure) -> Amazon.SellingPartner.Notifications.GetDestinationsResponse { try await self.contract.destinations.list().body }

    public func create(
        resourceSpecification: Amazon.SellingPartner.Notifications.DestinationResourceSpecification,
        name: String
    ) async throws(Amazon.SellingPartner.Notifications.Failure) -> Amazon.SellingPartner.Notifications.CreateDestinationResponse {
        try await self.contract.destinations.create(AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create(resourceSpecification: resourceSpecification, name: name)).body
    }

    public func listReply() async throws(Amazon.SellingPartner.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders, Amazon.SellingPartner.Notifications.GetDestinationsResponse>
    {
        try await self.contract.destinations.list()
    }

    public func createReply(
        resourceSpecification: Amazon.SellingPartner.Notifications.DestinationResourceSpecification,
        name: String
    ) async throws(Amazon.SellingPartner.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders, Amazon.SellingPartner.Notifications.CreateDestinationResponse>
    {
        try await self.contract.destinations.create(AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create(resourceSpecification: resourceSpecification, name: name))
    }
}
