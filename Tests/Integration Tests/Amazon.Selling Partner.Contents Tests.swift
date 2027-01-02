import Amazon_Selling_Partner_Feed_Contents
import Amazon_Selling_Partner_Notification_Contents
import Amazon_Selling_Partner_Report_Contents
import Byte
import File_System
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Contents Tests` {}

extension `Amazon.Selling Partner.Contents Tests` {
    @Test
    func `the examples in the schemas of notification contents are read and written`() throws {
        var count = 0
        count += Example.holds(try Example.documents("notifications/AnyOfferChangedNotification"), as: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.self)
        count += Example.holds(try Example.documents("notifications/BrandedItemContentChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.BrandedItemContentChange.self)
        count += Example.holds(
            try Example.documents("notifications/DataKioskQueryProcessingFinishedNotification"),
            as: Amazon.`Selling Partner`.NotificationContents.DataKioskQueryProcessingFinished.self
        )
        count += Example.holds(try Example.documents("notifications/DetailPageTrafficEventNotification"), as: Amazon.`Selling Partner`.NotificationContents.DetailPageTrafficEvent.self)
        count += Example.holds(try Example.documents("notifications/FBAOutboundShipmentStatusNotification"), as: Amazon.`Selling Partner`.NotificationContents.FBAOutboundShipmentStatus.self)
        count += Example.holds(try Example.documents("notifications/FeePromotionNotification"), as: Amazon.`Selling Partner`.NotificationContents.FeePromotion.self)
        count += Example.holds(try Example.documents("notifications/FeedProcessingFinishedNotification"), as: Amazon.`Selling Partner`.NotificationContents.FeedProcessingFinished.self)
        count += Example.holds(try Example.documents("notifications/FulfillmentOrderStatusNotification"), as: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatus.self)
        count += Example.holds(try Example.documents("notifications/ItemInventoryEventChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ItemInventoryEventChange.self)
        count += Example.holds(try Example.documents("notifications/ItemProductTypeChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ItemProductTypeChange.self)
        count += Example.holds(try Example.documents("notifications/ItemSalesEventChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ItemSalesEventChange.self)
        count += Example.holds(try Example.documents("notifications/ListingsItemIssuesChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChange.self)
        count += Example.holds(
            try Example.documents("notifications/ListingsItemIssuesChangeNotification_2023-12-13"),
            as: Amazon.`Selling Partner`.NotificationContents.ListingsItemIssuesChangeV2023.self
        )
        count += Example.holds(try Example.documents("notifications/ListingsItemMfnQuantityChange"), as: Amazon.`Selling Partner`.NotificationContents.ListingsItemMfnQuantityChange.self)
        count += Example.holds(try Example.documents("notifications/ListingsItemStatusChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ListingsItemStatusChange.self)
        count += Example.holds(
            try Example.documents("notifications/ListingsItemSubmissionStatusChangedNotification"),
            as: Amazon.`Selling Partner`.NotificationContents.ListingsItemSubmissionStatusChanged.self
        )
        count += Example.holds(try Example.documents("notifications/OrderChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.OrderChange.self)
        count += Example.holds(try Example.documents("notifications/PricingHealthNotification"), as: Amazon.`Selling Partner`.NotificationContents.PricingHealth.self)
        count += Example.holds(try Example.documents("notifications/ProductTypeDefinitionsChangeNotification"), as: Amazon.`Selling Partner`.NotificationContents.ProductTypeDefinitionsChange.self)
        count += Example.holds(try Example.documents("notifications/ReportProcessingFinishedNotification"), as: Amazon.`Selling Partner`.NotificationContents.ReportProcessingFinished.self)
        count += Example.holds(
            try Example.documents("notifications/ShipmentTrackingMilestoneChangedNotification"),
            as: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChanged.self
        )
        count += Example.holds(try Example.documents("notifications/TransactionUpdateNotification"), as: Amazon.`Selling Partner`.NotificationContents.TransactionUpdate.self)
        #expect(count > 0)
    }

    @Test
    func `the examples in the schemas of report contents are read and written`() throws {
        var count = 0
        count += Example.holds(try Example.documents("reports/accountHealthReport-2020-11-18"), as: Amazon.`Selling Partner`.ReportContents.AccountHealth.self)
        count += Example.holds(
            try Example.documents("reports/b2bProductOpportunitiesNotYetOnAmazonReport-2020-11-19"),
            as: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesNotYetOnAmazon.self
        )
        count += Example.holds(
            try Example.documents("reports/b2bProductOpportunitiesRecommendedForYouReport-2020-11-19"),
            as: Amazon.`Selling Partner`.ReportContents.B2bProductOpportunitiesRecommendedForYou.self
        )
        count += Example.holds(try Example.documents("reports/endUserDataReport"), as: Amazon.`Selling Partner`.ReportContents.EndUserData.self)
        count += Example.holds(try Example.documents("reports/marketplaceAsinPageViewMetrics"), as: Amazon.`Selling Partner`.ReportContents.MarketplaceAsinPageViewMetrics.self)
        count += Example.holds(try Example.documents("reports/promotionReport"), as: Amazon.`Selling Partner`.ReportContents.Promotion.self)
        count += Example.holds(try Example.documents("reports/sellerCouponReport"), as: Amazon.`Selling Partner`.ReportContents.SellerCoupon.self)
        count += Example.holds(try Example.documents("reports/sellerSalesAndTrafficReport"), as: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTraffic.self)
        count += Example.holds(try Example.documents("reports/sellingPartnerMarketBasketAnalysisReport"), as: Amazon.`Selling Partner`.ReportContents.SellingPartnerMarketBasketAnalysis.self)
        count += Example.holds(try Example.documents("reports/sellingPartnerRepeatPurchaseReport"), as: Amazon.`Selling Partner`.ReportContents.SellingPartnerRepeatPurchase.self)
        count += Example.holds(try Example.documents("reports/sellingPartnerSearchCatalogPerformanceReport"), as: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformance.self)
        count += Example.holds(try Example.documents("reports/sellingPartnerSearchQueryPerformanceReport"), as: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.self)
        count += Example.holds(try Example.documents("reports/sellingPartnerSearchTermsReport"), as: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.self)
        count += Example.holds(try Example.documents("reports/vendorCouponReport"), as: Amazon.`Selling Partner`.ReportContents.VendorCoupon.self)
        count += Example.holds(try Example.documents("reports/vendorForecastingReport"), as: Amazon.`Selling Partner`.ReportContents.VendorForecasting.self)
        count += Example.holds(try Example.documents("reports/vendorInventoryReport"), as: Amazon.`Selling Partner`.ReportContents.VendorInventory.self)
        count += Example.holds(try Example.documents("reports/vendorNetPureProductMarginReport"), as: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.self)
        count += Example.holds(try Example.documents("reports/vendorRealTimeInventoryReport"), as: Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.self)
        count += Example.holds(try Example.documents("reports/vendorRealTimeSalesReport"), as: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.self)
        count += Example.holds(try Example.documents("reports/vendorRealTimeTrafficReport"), as: Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.self)
        count += Example.holds(try Example.documents("reports/vendorSalesReport"), as: Amazon.`Selling Partner`.ReportContents.VendorSales.self)
        count += Example.holds(try Example.documents("reports/vendorTrafficReport"), as: Amazon.`Selling Partner`.ReportContents.VendorTraffic.self)
        #expect(count > 0)
    }

    @Test
    func `the example feeds Amazon publishes are read and written`() throws {
        var count = 0
        count += Example.holds([try Example.document("feeds/listings-feed-schema-v2.example")], as: Amazon.`Selling Partner`.FeedContents.ListingsFeed.self)
        count += Example.holds(
            [try Example.document("feeds/listings-feed-processing-report-schema-v2.example")],
            as: Amazon.`Selling Partner`.FeedContents.ListingsFeedProcessingReport.self
        )
        #expect(count == 2)
    }
}

extension Example {
    static func document(_ name: String) throws -> Self {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let content = try File(File.Path("\(folder)/Fixtures/schemas/\(name).json")).read.bytes()
        return Self(place: name, value: try JSON.coder.parse(content.span))
    }

    static func documents(_ name: String) throws -> [Self] {
        let schema = try document(name).value
        var examples = schema["examples"].array ?? []
        if examples.isEmpty, let reference = schema["$ref"].value.string, let last = reference.split(separator: "/").last {
            examples = schema["definitions"][String(last)]["examples"].array ?? []
        }
        return examples.enumerated().map { Self(place: "\(name) \($0.offset)", value: $0.element) }
    }
}
