public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var status: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.Status
        @Named("outboundShipments")
        public var outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipmentSummary]
        @Named("confirmedOn")
        public var confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("distributionIneligibleReasons")
        public var distributionIneligibleReasons: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionIneligibleReason]?
        @Named("eligibleProducts")
        public var eligibleProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]?
        public var products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]?
        @Named("shippedProducts")
        public var shippedProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            orderId: String,
            status: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.Status,
            outboundShipments: [Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundShipmentSummary],
            confirmedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            distributionIneligibleReasons: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionIneligibleReason]? = nil,
            eligibleProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil,
            products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil,
            shippedProducts: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.orderId = orderId
            self.status = status
            self.outboundShipments = outboundShipments
            self.confirmedOn = confirmedOn
            self.createdAt = createdAt
            self.distributionIneligibleReasons = distributionIneligibleReasons
            self.eligibleProducts = eligibleProducts
            self.products = products
            self.shippedProducts = shippedProducts
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONFIRMED": .confirmed
            case "CREATED": .created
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
        case .created: "CREATED"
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

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case created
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
