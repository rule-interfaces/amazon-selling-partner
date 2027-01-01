import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemResolutionReference: Hashable, Sendable, JSON.Coded {
        @Named("actionItemId")
        public var actionItemId: String
        public var resolution: Amazon.`Selling Partner`.ActionPlans.ActionItemResolutionRef

        public init(actionItemId: String, resolution: Amazon.`Selling Partner`.ActionPlans.ActionItemResolutionRef) {
            self.actionItemId = actionItemId
            self.resolution = resolution
        }
    }
}
