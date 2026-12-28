import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionItem")
        public var actionItem: Amazon.SellingPartner.ActionItems.ActionItem

        public init(actionItem: Amazon.SellingPartner.ActionItems.ActionItem) {
            self.actionItem = actionItem
        }
    }
}
