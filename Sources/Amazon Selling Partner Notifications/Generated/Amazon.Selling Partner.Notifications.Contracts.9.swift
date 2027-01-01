public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Notifications.Path {
    public struct Destination: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
        package let destinationId: String
    }
}

extension Amazon.`Selling Partner`.Notifications.Path {
    public func destination(_ destinationId: String) -> Amazon.`Selling Partner`.Notifications.Path.Destination { .init(contract: contract, destinationId: destinationId) }
}

extension Amazon.`Selling Partner`.Notifications.Path.Destination {
    public func get() async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.GetDestinationResponse {
        try await self.contract.destinations.get(destinationId: self.destinationId).body
    }

    public func delete() async throws(Amazon.`Selling Partner`.Notifications.Failure) -> Amazon.`Selling Partner`.Notifications.DeleteDestinationResponse {
        try await self.contract.destinations.delete(destinationId: self.destinationId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders, Amazon.`Selling Partner`.Notifications.GetDestinationResponse>
    {
        try await self.contract.destinations.get(destinationId: self.destinationId)
    }

    public func deleteReply() async throws(Amazon.`Selling Partner`.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders, Amazon.`Selling Partner`.Notifications.DeleteDestinationResponse>
    {
        try await self.contract.destinations.delete(destinationId: self.destinationId)
    }
}
