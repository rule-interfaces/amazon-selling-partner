public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItem: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.ActionPlans.ActionItemType
        public var description: Amazon.SellingPartner.ActionPlans.LocalizedText
        public var references: Amazon.SellingPartner.ActionPlans.ActionItemReferences?

        public init(
            type: Amazon.SellingPartner.ActionPlans.ActionItemType,
            description: Amazon.SellingPartner.ActionPlans.LocalizedText,
            references: Amazon.SellingPartner.ActionPlans.ActionItemReferences? = nil
        ) {
            self.type = type
            self.description = description
            self.references = references
        }
    }
}
