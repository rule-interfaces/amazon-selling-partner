import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesEventChangePayload: Hashable, Sendable, JSON.Coded {
        @Named("itemSalesEventChanges")
        public var itemSalesEventChanges: [Amazon.`Selling Partner`.NotificationContents.ItemSalesEventChangeItemSalesEventChange]

        public init(itemSalesEventChanges: [Amazon.`Selling Partner`.NotificationContents.ItemSalesEventChangeItemSalesEventChange]) {
            self.itemSalesEventChanges = itemSalesEventChanges
        }
    }
}
