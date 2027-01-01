public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        @Named("partnerMetadata")
        public var partnerMetadata: Amazon.`Selling Partner`.Finances.PartnerMetadata?
        @Named("balanceType")
        public var balanceType: Amazon.`Selling Partner`.Finances.Balance.BalanceType?
        public var amount: Amazon.`Selling Partner`.Finances.Currency?
        public var balances: [Amazon.`Selling Partner`.Finances.Balance]?
        @Named("asOfDate")
        public var asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            partnerMetadata: Amazon.`Selling Partner`.Finances.PartnerMetadata? = nil,
            balanceType: Amazon.`Selling Partner`.Finances.Balance.BalanceType? = nil,
            amount: Amazon.`Selling Partner`.Finances.Currency? = nil,
            balances: [Amazon.`Selling Partner`.Finances.Balance]? = nil,
            asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.partnerMetadata = partnerMetadata
            self.balanceType = balanceType
            self.amount = amount
            self.balances = balances
            self.asOfDate = asOfDate
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}

extension Amazon.`Selling Partner`.Finances.Balance.BalanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE": .available
            case "RESERVED": .reserved
            case "ACCOUNT_LEVEL_RESERVE": .accountLevelReserve
            case "DEFERRED": .deferred
            case "TOTAL": .total
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "AVAILABLE"
        case .reserved: "RESERVED"
        case .accountLevelReserve: "ACCOUNT_LEVEL_RESERVE"
        case .deferred: "DEFERRED"
        case .total: "TOTAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Finances.Balance {
    public enum BalanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case reserved
        case accountLevelReserve
        case deferred
        case total
        case other(String)
    }
}
