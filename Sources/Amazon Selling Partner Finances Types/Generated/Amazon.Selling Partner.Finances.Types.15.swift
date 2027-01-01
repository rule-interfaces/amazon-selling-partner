public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        @Named("contextType")
        public var contextType: String
        @Named("storeName")
        public var storeName: Amazon.`Selling Partner`.Finances.Context.StoreName?
        @Named("orderType")
        public var orderType: String?
        public var channel: String?
        @Named("sellerStoreName")
        public var sellerStoreName: String?
        @Named("providerId")
        public var providerId: String?
        public var asin: String?
        public var sku: String?
        @Named("quantityShipped")
        public var quantityShipped: Int32?
        @Named("fulfillmentNetwork")
        public var fulfillmentNetwork: String?
        @Named("paymentType")
        public var paymentType: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("paymentReference")
        public var paymentReference: String?
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var payments: [Amazon.`Selling Partner`.Finances.Payment]?
        @Named("deferralReason")
        public var deferralReason: String?
        @Named("maturityDate")
        public var maturityDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var promotions: [Amazon.`Selling Partner`.Finances.Promotion]?
        @Named("adjustmentId")
        public var adjustmentId: String?
        @Named("claimId")
        public var claimId: String?
        @Named("reasonCode")
        public var reasonCode: String?
        @Named("reasonDescription")
        public var reasonDescription: String?
        @Named("sellerOrderId")
        public var sellerOrderId: String?

        public init(
            contextType: String,
            storeName: Amazon.`Selling Partner`.Finances.Context.StoreName? = nil,
            orderType: String? = nil,
            channel: String? = nil,
            sellerStoreName: String? = nil,
            providerId: String? = nil,
            asin: String? = nil,
            sku: String? = nil,
            quantityShipped: Int32? = nil,
            fulfillmentNetwork: String? = nil,
            paymentType: String? = nil,
            paymentMethod: String? = nil,
            paymentReference: String? = nil,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payments: [Amazon.`Selling Partner`.Finances.Payment]? = nil,
            deferralReason: String? = nil,
            maturityDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            promotions: [Amazon.`Selling Partner`.Finances.Promotion]? = nil,
            adjustmentId: String? = nil,
            claimId: String? = nil,
            reasonCode: String? = nil,
            reasonDescription: String? = nil,
            sellerOrderId: String? = nil
        ) {
            self.contextType = contextType
            self.storeName = storeName
            self.orderType = orderType
            self.channel = channel
            self.sellerStoreName = sellerStoreName
            self.providerId = providerId
            self.asin = asin
            self.sku = sku
            self.quantityShipped = quantityShipped
            self.fulfillmentNetwork = fulfillmentNetwork
            self.paymentType = paymentType
            self.paymentMethod = paymentMethod
            self.paymentReference = paymentReference
            self.paymentDate = paymentDate
            self.payments = payments
            self.deferralReason = deferralReason
            self.maturityDate = maturityDate
            self.startTime = startTime
            self.endTime = endTime
            self.promotions = promotions
            self.adjustmentId = adjustmentId
            self.claimId = claimId
            self.reasonCode = reasonCode
            self.reasonDescription = reasonDescription
            self.sellerOrderId = sellerOrderId
        }
    }
}

extension Amazon.`Selling Partner`.Finances.Context.StoreName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON_HAUL": .amazonHaul
            case "AMAZON_FBA_FROM_ORIGIN": .amazonFbaFromOrigin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonHaul: "AMAZON_HAUL"
        case .amazonFbaFromOrigin: "AMAZON_FBA_FROM_ORIGIN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Finances.Context {
    public enum StoreName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonHaul
        case amazonFbaFromOrigin
        case other(String)
    }
}
