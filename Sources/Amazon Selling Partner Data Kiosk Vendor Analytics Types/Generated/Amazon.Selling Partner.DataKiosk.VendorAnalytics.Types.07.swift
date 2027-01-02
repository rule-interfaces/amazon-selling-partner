public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum CustomerSatisfaction {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction> {
    public func customerReturnTopics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction, Value?> {
        .init("customerReturnTopics", choosing: choose(.init())) { $0.optional }
    }

    public var customerReturns: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction, Int64?> { .init("customerReturns") }

    public func customerReviews<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviews> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviews>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviews, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction, Value?> {
        .init("customerReviews", choosing: choose(.init())) { $0.optional }
    }
}
