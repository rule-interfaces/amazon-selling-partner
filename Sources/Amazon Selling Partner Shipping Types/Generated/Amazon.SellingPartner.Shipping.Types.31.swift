import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelResult: Hashable, Sendable, JSON.Coded {
        @Named("containerReferenceId")
        public var containerReferenceId: String?
        @Named("trackingId")
        public var trackingId: String?
        public var label: Amazon.SellingPartner.Shipping.Label?

        public init(containerReferenceId: String? = nil, trackingId: String? = nil, label: Amazon.SellingPartner.Shipping.Label? = nil) {
            self.containerReferenceId = containerReferenceId
            self.trackingId = trackingId
            self.label = label
        }
    }
}
