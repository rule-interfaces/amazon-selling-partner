public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemReferences: Hashable, Sendable, JSON.Coded {
        public var steps: [Amazon.SellingPartner.ActionPlans.ActionItemStepReference]?

        public init(steps: [Amazon.SellingPartner.ActionPlans.ActionItemStepReference]? = nil) {
            self.steps = steps
        }
    }
}
