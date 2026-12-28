public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputValue: Hashable, Sendable, JSON.Coded {
        public var value: [String]

        public init(value: [String]) {
            self.value = value
        }
    }
}
