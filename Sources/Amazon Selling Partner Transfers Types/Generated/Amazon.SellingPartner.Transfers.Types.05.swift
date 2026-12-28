public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectedPayout: Hashable, Sendable, JSON.Coded {
        @Named("partnerMetadata")
        public var partnerMetadata: Amazon.SellingPartner.Transfers.PartnerMetadata
        public var status: Amazon.SellingPartner.Transfers.ExpectedPayout.Status
        public var amount: Amazon.SellingPartner.Transfers.Currency?
        public var period: Amazon.SellingPartner.Transfers.Period?
        @Named("scheduledDate")
        public var scheduledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("accountTail")
        public var accountTail: String?
        @Named("paymentMethod")
        public var paymentMethod: Amazon.SellingPartner.Transfers.ExpectedPayout.PaymentMethod?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.Transfers.RelatedIdentifier]?

        public init(
            partnerMetadata: Amazon.SellingPartner.Transfers.PartnerMetadata,
            status: Amazon.SellingPartner.Transfers.ExpectedPayout.Status,
            amount: Amazon.SellingPartner.Transfers.Currency? = nil,
            period: Amazon.SellingPartner.Transfers.Period? = nil,
            scheduledDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountTail: String? = nil,
            paymentMethod: Amazon.SellingPartner.Transfers.ExpectedPayout.PaymentMethod? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.Transfers.RelatedIdentifier]? = nil
        ) {
            self.partnerMetadata = partnerMetadata
            self.status = status
            self.amount = amount
            self.period = period
            self.scheduledDate = scheduledDate
            self.accountTail = accountTail
            self.paymentMethod = paymentMethod
            self.relatedIdentifiers = relatedIdentifiers
        }
    }
}

extension Amazon.SellingPartner.Transfers.ExpectedPayout.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "DISABLED": .disabled
            case "AT_RISK": .atRisk
            case "NO_PAYOUT_EXPECTED": .noPayoutExpected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .disabled: "DISABLED"
        case .atRisk: "AT_RISK"
        case .noPayoutExpected: "NO_PAYOUT_EXPECTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Transfers.ExpectedPayout.PaymentMethod {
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

extension Amazon.SellingPartner.Transfers.ExpectedPayout {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case disabled
        case atRisk
        case noPayoutExpected
        case other(String)
    }
}

extension Amazon.SellingPartner.Transfers.ExpectedPayout {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case debitCard
        case other(String)
    }
}
