public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundEligibility: Hashable, Sendable, JSON.Coded {
        @Named("packagesToInbound")
        public var packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.SkuEligibility]
        @Named("previewedAt")
        public var previewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility.Status
        @Named("ineligibilityReasons")
        public var ineligibilityReasons: [Amazon.SellingPartner.WarehousingAndDistribution.OrderIneligibilityReason]?

        public init(
            packagesToInbound: [Amazon.SellingPartner.WarehousingAndDistribution.SkuEligibility],
            previewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility.Status,
            ineligibilityReasons: [Amazon.SellingPartner.WarehousingAndDistribution.OrderIneligibilityReason]? = nil
        ) {
            self.packagesToInbound = packagesToInbound
            self.previewedAt = previewedAt
            self.status = status
            self.ineligibilityReasons = ineligibilityReasons
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ELIGIBLE": .eligible
            case "INELIGIBLE": .ineligible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "ELIGIBLE"
        case .ineligible: "INELIGIBLE"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.InboundEligibility {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case ineligible
        case other(String)
    }
}
