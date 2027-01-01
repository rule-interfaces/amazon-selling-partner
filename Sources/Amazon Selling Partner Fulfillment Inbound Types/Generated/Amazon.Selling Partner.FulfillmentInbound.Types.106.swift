public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRequirements: Hashable, Sendable, JSON.Coded {
        public var modes: [String]
        public var solution: String

        public init(modes: [String], solution: String) {
            self.modes = modes
            self.solution = solution
        }
    }
}
