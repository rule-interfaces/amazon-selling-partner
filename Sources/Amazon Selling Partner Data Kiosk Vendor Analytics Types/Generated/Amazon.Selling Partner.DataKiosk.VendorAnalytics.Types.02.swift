public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Analytics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics> {
    public func manufacturingView<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.DateGranularity,
        currencyCode: String? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingView, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics, [Value?]?> {
        .init(
            "manufacturingView",
            [
                .init("aggregateBy", .required(.named("DateGranularity")), aggregateBy),
                .init("currencyCode", .named("String"), currencyCode),
                .init("endDate", .required(.named("Date")), endDate),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }

    public func sourcingView<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.DateGranularity,
        currencyCode: String? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingView, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics, [Value?]?> {
        .init(
            "sourcingView",
            [
                .init("aggregateBy", .required(.named("DateGranularity")), aggregateBy),
                .init("currencyCode", .named("String"), currencyCode),
                .init("endDate", .required(.named("Date")), endDate),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }
}
