public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum CustomerReviewTopics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics> {
    public var negativeReviewTopicImpactOnStarRating: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> {
        .init("negativeReviewTopicImpactOnStarRating")
    }

    public var negativeReviewTopicTrends: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> { .init("negativeReviewTopicTrends") }

    public var negativeReviewTopics: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> { .init("negativeReviewTopics") }

    public var positiveReviewTopicImpactOnStarRating: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> {
        .init("positiveReviewTopicImpactOnStarRating")
    }

    public var positiveReviewTopicTrends: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> { .init("positiveReviewTopicTrends") }

    public var positiveReviewTopics: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerReviewTopics, String?> { .init("positiveReviewTopics") }
}
