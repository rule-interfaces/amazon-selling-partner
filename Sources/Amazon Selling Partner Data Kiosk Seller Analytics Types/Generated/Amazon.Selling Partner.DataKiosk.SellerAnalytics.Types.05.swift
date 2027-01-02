public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum Analytics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Analytics> {
    public func sellerAnalyticsView<Value>(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.DateGranularity,
        currencyCode: String? = nil,
        marketplaceId: [String],
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsView, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Analytics, [Value?]?> {
        .init(
            "sellerAnalyticsView",
            [
                .init("startDate", .required(.named("Date")), startDate),
                .init("endDate", .required(.named("Date")), endDate),
                .init("aggregateBy", .required(.named("DateGranularity")), aggregateBy),
                .init("currencyCode", .named("String"), currencyCode),
                .init("marketplaceId", .required(.list(.required(.named("String")))), marketplaceId),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }
}
