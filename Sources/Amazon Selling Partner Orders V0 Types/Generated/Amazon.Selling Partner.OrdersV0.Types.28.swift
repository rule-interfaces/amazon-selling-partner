import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApprovedAttribute: Hashable, Sendable, JSON.Coded {
        @Named("attributeName")
        public var attributeName: String
        @Named("originalValue")
        public var originalValue: String
        @Named("approvedValue")
        public var approvedValue: String

        public init(attributeName: String, originalValue: String, approvedValue: String) {
            self.attributeName = attributeName
            self.originalValue = originalValue
            self.approvedValue = approvedValue
        }
    }
}
