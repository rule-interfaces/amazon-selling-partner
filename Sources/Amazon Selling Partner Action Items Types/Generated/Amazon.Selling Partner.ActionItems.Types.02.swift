import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetActionItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionItem")
        public var actionItem: Amazon.`Selling Partner`.ActionItems.ActionItem

        public init(actionItem: Amazon.`Selling Partner`.ActionItems.ActionItem) {
            self.actionItem = actionItem
        }
    }
}
