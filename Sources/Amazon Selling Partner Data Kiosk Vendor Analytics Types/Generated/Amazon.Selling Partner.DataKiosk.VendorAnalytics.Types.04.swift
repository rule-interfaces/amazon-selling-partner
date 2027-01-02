public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum CustomerReturnTopics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics> {
    public var browseNodeReturnTopicTrends: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics, String?> { .init("browseNodeReturnTopicTrends") }

    public var browseNodeReturnTopics: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReturnTopics, String?> { .init("browseNodeReturnTopics") }
}
