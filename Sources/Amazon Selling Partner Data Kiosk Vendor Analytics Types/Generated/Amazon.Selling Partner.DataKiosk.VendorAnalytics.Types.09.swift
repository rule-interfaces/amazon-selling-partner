public import Coder
public import GraphQL_Interface
public import IETF_RFC_3339
import JSON_IETF_RFC_3339

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ForecastedDemandWeekly {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly> {
    public func demand<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly, Value?> {
        .init("demand", choosing: choose(.init())) { $0.optional }
    }

    public var endDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("endDate") }

    public var startDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly, Coder::Coder.Text<IETF.RFC.`3339`.FullDate>> { .init("startDate") }

    public var weekNumber: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly, Int32> { .init("weekNumber") }
}
