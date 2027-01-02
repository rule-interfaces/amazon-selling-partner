public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInventoryEventChangeItemInventoryEventChange: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asin: String
        @Named("highlyAvailableInventory")
        public var highlyAvailableInventory: Int64

        public init(
            accountId: String,
            marketplaceId: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            asin: String,
            highlyAvailableInventory: Int64
        ) {
            self.accountId = accountId
            self.marketplaceId = marketplaceId
            self.startTime = startTime
            self.endTime = endTime
            self.asin = asin
            self.highlyAvailableInventory = highlyAvailableInventory
        }
    }
}
