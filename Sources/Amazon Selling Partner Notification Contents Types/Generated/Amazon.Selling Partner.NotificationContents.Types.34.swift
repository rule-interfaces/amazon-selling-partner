import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInventoryEventChangePayload: Hashable, Sendable, JSON.Coded {
        @Named("itemInventoryEventChanges")
        public var itemInventoryEventChanges: [Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangeItemInventoryEventChange]

        public init(itemInventoryEventChanges: [Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChangeItemInventoryEventChange]) {
            self.itemInventoryEventChanges = itemInventoryEventChanges
        }
    }
}
