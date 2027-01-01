public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItem: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.ActionPlans.ActionItemType
        public var description: Amazon.`Selling Partner`.ActionPlans.LocalizedText
        public var references: Amazon.`Selling Partner`.ActionPlans.ActionItemReferences?

        public init(
            type: Amazon.`Selling Partner`.ActionPlans.ActionItemType,
            description: Amazon.`Selling Partner`.ActionPlans.LocalizedText,
            references: Amazon.`Selling Partner`.ActionPlans.ActionItemReferences? = nil
        ) {
            self.type = type
            self.description = description
            self.references = references
        }
    }
}
