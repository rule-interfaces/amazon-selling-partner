public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Notifications.Path {
    public struct Destinations: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
    }
}

extension Amazon.`Selling Partner`.Notifications.Path {
    public var destinations: Amazon.`Selling Partner`.Notifications.Path.Destinations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Notifications.Path.Destinations {
    public func list() async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.GetDestinationsResponse {
        try await self.contract.destinations.list().body
    }

    public func create(
        resourceSpecification: Amazon.`Selling Partner`.Notifications.DestinationResourceSpecification,
        name: String
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.CreateDestinationResponse {
        try await self.contract.destinations.create(AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create(resourceSpecification: resourceSpecification, name: name)).body
    }

    public func listReply() async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.ListHeaders, Amazon.`Selling Partner`.Notifications.GetDestinationsResponse>
    {
        try await self.contract.destinations.list()
    }

    public func createReply(
        resourceSpecification: Amazon.`Selling Partner`.Notifications.DestinationResourceSpecification,
        name: String
    ) async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.CreateHeaders, Amazon.`Selling Partner`.Notifications.CreateDestinationResponse>
    {
        try await self.contract.destinations.create(AmazonSellingPartnerNotificationsContracts.API.Destinations.Request.Create(resourceSpecification: resourceSpecification, name: name))
    }
}
