public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemSalesEventChangeItemSalesEventChange: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("currencyCode")
        public var currencyCode: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asin: String
        @Named("orderedUnits")
        public var orderedUnits: Int64
        @Named("orderedRevenue")
        public var orderedRevenue: JSON.Decimal

        public init(
            accountId: String,
            marketplaceId: String,
            currencyCode: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            asin: String,
            orderedUnits: Int64,
            orderedRevenue: JSON.Decimal
        ) {
            self.accountId = accountId
            self.marketplaceId = marketplaceId
            self.currencyCode = currencyCode
            self.startTime = startTime
            self.endTime = endTime
            self.asin = asin
            self.orderedUnits = orderedUnits
            self.orderedRevenue = orderedRevenue
        }
    }
}
