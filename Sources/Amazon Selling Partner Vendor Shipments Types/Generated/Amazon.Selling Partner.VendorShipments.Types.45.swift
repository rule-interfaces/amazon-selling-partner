import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerSequenceNumbers: Hashable, Sendable, JSON.Coded {
        @Named("containerSequenceNumber")
        public var containerSequenceNumber: String?

        public init(containerSequenceNumber: String? = nil) {
            self.containerSequenceNumber = containerSequenceNumber
        }
    }
}
