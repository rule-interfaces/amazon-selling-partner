public import Amazon_Selling_Partner_Notifications_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Notifications.Path {
    public struct Destination: Sendable {
        package let contract: AmazonSellingPartnerNotificationsContracts.API
        package let destinationId: String
    }
}

extension Amazon.SellingPartner.Notifications.Path {
    public func destination(_ destinationId: String) -> Amazon.SellingPartner.Notifications.Path.Destination { .init(contract: contract, destinationId: destinationId) }
}

extension Amazon.SellingPartner.Notifications.Path.Destination {
    public func get() async throws(Amazon.SellingPartner.Notifications.Failure) -> Amazon.SellingPartner.Notifications.GetDestinationResponse {
        try await self.contract.destinations.get(destinationId: self.destinationId).body
    }

    public func delete() async throws(Amazon.SellingPartner.Notifications.Failure) -> Amazon.SellingPartner.Notifications.DeleteDestinationResponse {
        try await self.contract.destinations.delete(destinationId: self.destinationId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.GetHeaders, Amazon.SellingPartner.Notifications.GetDestinationResponse>
    {
        try await self.contract.destinations.get(destinationId: self.destinationId)
    }

    public func deleteReply() async throws(Amazon.SellingPartner.Notifications.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerNotificationsContracts.API.Destinations.Reply.DeleteHeaders, Amazon.SellingPartner.Notifications.DeleteDestinationResponse>
    {
        try await self.contract.destinations.delete(destinationId: self.destinationId)
    }
}
