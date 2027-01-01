public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemReferences: Hashable, Sendable, JSON.Coded {
        public var steps: [Amazon.`Selling Partner`.ActionPlans.ActionItemStepReference]?

        public init(steps: [Amazon.`Selling Partner`.ActionPlans.ActionItemStepReference]? = nil) {
            self.steps = steps
        }
    }
}
