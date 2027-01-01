public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentId")
        public var shipmentId: String
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("ItemList")
        public var itemList: [Amazon.`Selling Partner`.MerchantFulfillment.Item]
        @Named("ShipFromAddress")
        public var shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address
        @Named("ShipToAddress")
        public var shipToAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address
        @Named("PackageDimensions")
        public var packageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions
        @Named("Weight")
        public var weight: Amazon.`Selling Partner`.MerchantFulfillment.Weight
        @Named("Insurance")
        public var insurance: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount
        @Named("ShippingService")
        public var shippingService: Amazon.`Selling Partner`.MerchantFulfillment.ShippingService
        @Named("Label")
        public var label: Amazon.`Selling Partner`.MerchantFulfillment.Label
        @Named("Status")
        public var status: Amazon.`Selling Partner`.MerchantFulfillment.Shipment.Status
        @Named("CreatedDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("SellerOrderId")
        public var sellerOrderId: String?
        @Named("TrackingId")
        public var trackingId: String?
        @Named("LastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            shipmentId: String,
            amazonOrderId: String,
            itemList: [Amazon.`Selling Partner`.MerchantFulfillment.Item],
            shipFromAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address,
            shipToAddress: Amazon.`Selling Partner`.MerchantFulfillment.Address,
            packageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions,
            weight: Amazon.`Selling Partner`.MerchantFulfillment.Weight,
            insurance: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount,
            shippingService: Amazon.`Selling Partner`.MerchantFulfillment.ShippingService,
            label: Amazon.`Selling Partner`.MerchantFulfillment.Label,
            status: Amazon.`Selling Partner`.MerchantFulfillment.Shipment.Status,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sellerOrderId: String? = nil,
            trackingId: String? = nil,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.shipmentId = shipmentId
            self.amazonOrderId = amazonOrderId
            self.itemList = itemList
            self.shipFromAddress = shipFromAddress
            self.shipToAddress = shipToAddress
            self.packageDimensions = packageDimensions
            self.weight = weight
            self.insurance = insurance
            self.shippingService = shippingService
            self.label = label
            self.status = status
            self.createdDate = createdDate
            self.sellerOrderId = sellerOrderId
            self.trackingId = trackingId
            self.lastUpdatedDate = lastUpdatedDate
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Shipment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Purchased": .purchased
            case "RefundPending": .refundPending
            case "RefundRejected": .refundRejected
            case "RefundApplied": .refundApplied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .purchased: "Purchased"
        case .refundPending: "RefundPending"
        case .refundRejected: "RefundRejected"
        case .refundApplied: "RefundApplied"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.Shipment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purchased
        case refundPending
        case refundRejected
        case refundApplied
        case other(String)
    }
}
