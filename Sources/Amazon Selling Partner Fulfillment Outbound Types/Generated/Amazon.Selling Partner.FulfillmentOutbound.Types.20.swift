import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewServiceLevel: Hashable, Sendable, JSON.Coded {
        @Named("serviceTiers")
        public var serviceTiers: [String]?

        public init(serviceTiers: [String]? = nil) {
            self.serviceTiers = serviceTiers
        }
    }
}
