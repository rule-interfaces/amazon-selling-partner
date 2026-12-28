import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemResolutionReference: Hashable, Sendable, JSON.Coded {
        @Named("actionItemId")
        public var actionItemId: String
        public var resolution: Amazon.SellingPartner.ActionPlans.ActionItemResolutionRef

        public init(actionItemId: String, resolution: Amazon.SellingPartner.ActionPlans.ActionItemResolutionRef) {
            self.actionItemId = actionItemId
            self.resolution = resolution
        }
    }
}
