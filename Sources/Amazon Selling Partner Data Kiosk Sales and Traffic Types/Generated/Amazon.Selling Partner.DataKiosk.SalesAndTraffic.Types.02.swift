public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum Analytics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics> {
    public func salesAndTrafficByAsin<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.AsinGranularity,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        marketplaceIds: [String],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByAsin> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByAsin>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByAsin, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics, [Value?]?> {
        .init(
            "salesAndTrafficByAsin",
            [
                .init("aggregateBy", .required(.named("AsinGranularity")), aggregateBy),
                .init("endDate", .required(.named("Date")), endDate),
                .init("marketplaceIds", .required(.list(.required(.named("String")))), marketplaceIds),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }

    public func salesAndTrafficByDate<Value>(
        aggregateBy: Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.DateGranularity,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        marketplaceIds: [String],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficByDate, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics, [Value?]?> {
        .init(
            "salesAndTrafficByDate",
            [
                .init("aggregateBy", .required(.named("DateGranularity")), aggregateBy),
                .init("endDate", .required(.named("Date")), endDate),
                .init("marketplaceIds", .required(.list(.required(.named("String")))), marketplaceIds),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }

    public func salesAndTrafficTrends<Value>(
        asinAggregation: Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.AsinGranularity,
        dateAggregation: Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.DateGranularity,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        filters: [Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.MarketplaceAsinFilter],
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.SalesAndTrafficTrends, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics, [Value?]?> {
        .init(
            "salesAndTrafficTrends",
            [
                .init("asinAggregation", .required(.named("AsinGranularity")), asinAggregation),
                .init("dateAggregation", .required(.named("DateGranularity")), dateAggregation),
                .init("endDate", .required(.named("Date")), endDate),
                .init("filters", .required(.list(.required(.named("MarketplaceAsinFilter")))), filters),
                .init("startDate", .required(.named("Date")), startDate),
            ],
            choosing: choose(.init())
        ) {
            $0.optional.list.optional
        }
    }
}
