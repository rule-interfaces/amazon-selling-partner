public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorInventoryInventoryByAsin: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("netReceivedInventoryCost")
        public var netReceivedInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount
        @Named("netReceivedInventoryUnits")
        public var netReceivedInventoryUnits: Int64
        @Named("openPurchaseOrderUnits")
        public var openPurchaseOrderUnits: Int64
        @Named("sellableOnHandInventoryCost")
        public var sellableOnHandInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount
        @Named("sellableOnHandInventoryUnits")
        public var sellableOnHandInventoryUnits: Int64
        @Named("vendorConfirmationRate")
        public var vendorConfirmationRate: JSON.Decimal?
        @Named("averageVendorLeadTimeDays")
        public var averageVendorLeadTimeDays: JSON.Decimal?
        @Named("sellThroughRate")
        public var sellThroughRate: JSON.Decimal?
        @Named("unfilledCustomerOrderedUnits")
        public var unfilledCustomerOrderedUnits: Int64?
        @Named("unsellableOnHandInventoryCost")
        public var unsellableOnHandInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryPositiveAmount?
        @Named("unsellableOnHandInventoryUnits")
        public var unsellableOnHandInventoryUnits: Int64?
        @Named("aged90PlusDaysSellableInventoryCost")
        public var aged90PlusDaysSellableInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount?
        @Named("aged90PlusDaysSellableInventoryUnits")
        public var aged90PlusDaysSellableInventoryUnits: Int64?
        @Named("unhealthyInventoryCost")
        public var unhealthyInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryPositiveAmount?
        @Named("unhealthyInventoryUnits")
        public var unhealthyInventoryUnits: Int64?
        @Named("procurableProductOutOfStockRate")
        public var procurableProductOutOfStockRate: JSON.Decimal?
        public var uft: JSON.Decimal?
        @Named("receiveFillRate")
        public var receiveFillRate: JSON.Decimal?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            netReceivedInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount,
            netReceivedInventoryUnits: Int64,
            openPurchaseOrderUnits: Int64,
            sellableOnHandInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount,
            sellableOnHandInventoryUnits: Int64,
            vendorConfirmationRate: JSON.Decimal? = nil,
            averageVendorLeadTimeDays: JSON.Decimal? = nil,
            sellThroughRate: JSON.Decimal? = nil,
            unfilledCustomerOrderedUnits: Int64? = nil,
            unsellableOnHandInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryPositiveAmount? = nil,
            unsellableOnHandInventoryUnits: Int64? = nil,
            aged90PlusDaysSellableInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryAmount? = nil,
            aged90PlusDaysSellableInventoryUnits: Int64? = nil,
            unhealthyInventoryCost: Amazon.`Selling Partner`.ReportContents.VendorInventoryPositiveAmount? = nil,
            unhealthyInventoryUnits: Int64? = nil,
            procurableProductOutOfStockRate: JSON.Decimal? = nil,
            uft: JSON.Decimal? = nil,
            receiveFillRate: JSON.Decimal? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.netReceivedInventoryCost = netReceivedInventoryCost
            self.netReceivedInventoryUnits = netReceivedInventoryUnits
            self.openPurchaseOrderUnits = openPurchaseOrderUnits
            self.sellableOnHandInventoryCost = sellableOnHandInventoryCost
            self.sellableOnHandInventoryUnits = sellableOnHandInventoryUnits
            self.vendorConfirmationRate = vendorConfirmationRate
            self.averageVendorLeadTimeDays = averageVendorLeadTimeDays
            self.sellThroughRate = sellThroughRate
            self.unfilledCustomerOrderedUnits = unfilledCustomerOrderedUnits
            self.unsellableOnHandInventoryCost = unsellableOnHandInventoryCost
            self.unsellableOnHandInventoryUnits = unsellableOnHandInventoryUnits
            self.aged90PlusDaysSellableInventoryCost = aged90PlusDaysSellableInventoryCost
            self.aged90PlusDaysSellableInventoryUnits = aged90PlusDaysSellableInventoryUnits
            self.unhealthyInventoryCost = unhealthyInventoryCost
            self.unhealthyInventoryUnits = unhealthyInventoryUnits
            self.procurableProductOutOfStockRate = procurableProductOutOfStockRate
            self.uft = uft
            self.receiveFillRate = receiveFillRate
        }
    }
}
