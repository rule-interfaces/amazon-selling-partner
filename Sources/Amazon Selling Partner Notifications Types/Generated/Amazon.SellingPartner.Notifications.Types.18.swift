import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("destinationId")
        public var destinationId: String
        public var resource: Amazon.SellingPartner.Notifications.DestinationResource

        public init(name: String, destinationId: String, resource: Amazon.SellingPartner.Notifications.DestinationResource) {
            self.name = name
            self.destinationId = destinationId
            self.resource = resource
        }
    }
}
