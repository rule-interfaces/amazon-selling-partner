public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("orderStatus")
        public var orderStatus: Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder.OrderStatus
        @Named("outboundShipments")
        public var outboundShipments: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundShipment]
        @Named("confirmedOn")
        public var confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eligiblePackagesToOutbound")
        public var eligiblePackagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("eligibleProductsToOutbound")
        public var eligibleProductsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]?
        @Named("executionErrors")
        public var executionErrors: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundExecutionError]?
        @Named("orderPreferences")
        public var orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]?
        @Named("packagesToOutbound")
        public var packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("productsToOutbound")
        public var productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]?
        @Named("shippedOutboundPackages")
        public var shippedOutboundPackages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]?
        @Named("shippedOutboundProducts")
        public var shippedOutboundProducts: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderId: String,
            orderStatus: Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder.OrderStatus,
            outboundShipments: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundShipment],
            confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eligiblePackagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            eligibleProductsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
            executionErrors: [Amazon.SellingPartner.WarehousingAndDistribution.OutboundExecutionError]? = nil,
            orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]? = nil,
            packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
            shippedOutboundPackages: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
            shippedOutboundProducts: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderId = orderId
            self.orderStatus = orderStatus
            self.outboundShipments = outboundShipments
            self.confirmedOn = confirmedOn
            self.createdAt = createdAt
            self.eligiblePackagesToOutbound = eligiblePackagesToOutbound
            self.eligibleProductsToOutbound = eligibleProductsToOutbound
            self.executionErrors = executionErrors
            self.orderPreferences = orderPreferences
            self.packagesToOutbound = packagesToOutbound
            self.productsToOutbound = productsToOutbound
            self.shippedOutboundPackages = shippedOutboundPackages
            self.shippedOutboundProducts = shippedOutboundProducts
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONFIRMED": .confirmed
            case "DRAFT": .draft
            case "ELIGIBLE": .eligible
            case "EXECUTING": .executing
            case "FAILURE": .failure
            case "INELIGIBLE": .ineligible
            case "INVENTORY_OUTBOUND": .inventoryOutbound
            case "SUCCESS": .success
            case "VALIDATING": .validating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "CONFIRMED"
        case .draft: "DRAFT"
        case .eligible: "ELIGIBLE"
        case .executing: "EXECUTING"
        case .failure: "FAILURE"
        case .ineligible: "INELIGIBLE"
        case .inventoryOutbound: "INVENTORY_OUTBOUND"
        case .success: "SUCCESS"
        case .validating: "VALIDATING"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrder {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case draft
        case eligible
        case executing
        case failure
        case ineligible
        case inventoryOutbound
        case success
        case validating
        case other(String)
    }
}
