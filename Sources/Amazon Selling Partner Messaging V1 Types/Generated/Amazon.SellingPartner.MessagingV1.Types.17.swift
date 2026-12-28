public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagingAction: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
