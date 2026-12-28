public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payout: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("partnerMetadata")
        public var partnerMetadata: Amazon.SellingPartner.Transfers.PartnerMetadata
        @Named("currentStatus")
        public var currentStatus: Amazon.SellingPartner.Transfers.Payout.CurrentStatus
        @Named("statusHistory")
        public var statusHistory: [Amazon.SellingPartner.Transfers.PayoutStatusEntry]
        public var type: Amazon.SellingPartner.Transfers.Payout.TypeValue?
        public var amount: Amazon.SellingPartner.Transfers.Currency?
        @Named("accountTail")
        public var accountTail: String?
        @Named("paymentMethod")
        public var paymentMethod: Amazon.SellingPartner.Transfers.Payout.PaymentMethod?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("paymentRail")
        public var paymentRail: String?
        @Named("traceId")
        public var traceId: String?
        public var period: Amazon.SellingPartner.Transfers.Period?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.Transfers.RelatedIdentifier]?

        public init(
            id: String,
            partnerMetadata: Amazon.SellingPartner.Transfers.PartnerMetadata,
            currentStatus: Amazon.SellingPartner.Transfers.Payout.CurrentStatus,
            statusHistory: [Amazon.SellingPartner.Transfers.PayoutStatusEntry],
            type: Amazon.SellingPartner.Transfers.Payout.TypeValue? = nil,
            amount: Amazon.SellingPartner.Transfers.Currency? = nil,
            accountTail: String? = nil,
            paymentMethod: Amazon.SellingPartner.Transfers.Payout.PaymentMethod? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentRail: String? = nil,
            traceId: String? = nil,
            period: Amazon.SellingPartner.Transfers.Period? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.Transfers.RelatedIdentifier]? = nil
        ) {
            self.id = id
            self.partnerMetadata = partnerMetadata
            self.currentStatus = currentStatus
            self.statusHistory = statusHistory
            self.type = type
            self.amount = amount
            self.accountTail = accountTail
            self.paymentMethod = paymentMethod
            self.creationDate = creationDate
            self.paymentRail = paymentRail
            self.traceId = traceId
            self.period = period
            self.relatedIdentifiers = relatedIdentifiers
        }
    }
}

extension Amazon.SellingPartner.Transfers.Payout.CurrentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "IN_TRANSIT": .inTransit
            case "PAID": .paid
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "NO_PAYOUT": .noPayout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .inTransit: "IN_TRANSIT"
        case .paid: "PAID"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .noPayout: "NO_PAYOUT"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Transfers.Payout.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "ON_DEMAND": .onDemand
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .onDemand: "ON_DEMAND"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Transfers.Payout.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_ACCOUNT": .bankAccount
            case "DEBIT_CARD": .debitCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BANK_ACCOUNT"
        case .debitCard: "DEBIT_CARD"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Transfers.Payout {
    public enum CurrentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case inTransit
        case paid
        case failed
        case cancelled
        case noPayout
        case other(String)
    }
}

extension Amazon.SellingPartner.Transfers.Payout {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case onDemand
        case other(String)
    }
}

extension Amazon.SellingPartner.Transfers.Payout {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case debitCard
        case other(String)
    }
}
