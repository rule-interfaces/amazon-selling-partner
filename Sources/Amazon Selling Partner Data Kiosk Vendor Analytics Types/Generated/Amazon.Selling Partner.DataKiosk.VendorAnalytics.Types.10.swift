public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum GroupByAttributes {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes> {
    public var asin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("asin") }

    public var binding: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("binding") }

    public var brand: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("brand") }

    public var brandCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("brandCode") }

    public var color: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("color") }

    public var ean: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("ean") }

    public var isbn13: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("isbn13") }

    public var manufacturerCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("manufacturerCode") }

    public var modelNumber: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("modelNumber") }

    public func msrp<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, Value?> {
        .init("msrp", choosing: choose(.init())) { $0.optional }
    }

    public var parentAsin: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("parentAsin") }

    public var prepInstructions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("prepInstructions") }

    public var prepInstructionsPerformedBy: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("prepInstructionsPerformedBy") }

    public var productGroup: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("productGroup") }

    public var productTitle: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("productTitle") }

    public var releaseDate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("releaseDate") }

    public var replenishmentCategory: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("replenishmentCategory") }

    public var shipToCity: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("shipToCity") }

    public var shipToCountryCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("shipToCountryCode") }

    public var shipToStateOrProvince: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("shipToStateOrProvince") }

    public var shipToZipCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("shipToZipCode") }

    public var upc: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("upc") }

    public var vendorCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, String?> { .init("vendorCode") }
}
