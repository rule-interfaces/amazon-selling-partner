public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("balanceAmount")
        public var balanceAmount: JSON.Decimal
        @Named("balanceCurrency")
        public var balanceCurrency: String
        @Named("lastUpdateDate")
        public var lastUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("balanceType")
        public var balanceType: Amazon.`Selling Partner`.SellerWallet.Balance.BalanceType?

        public init(
            accountId: String,
            balanceAmount: JSON.Decimal,
            balanceCurrency: String,
            lastUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            balanceType: Amazon.`Selling Partner`.SellerWallet.Balance.BalanceType? = nil
        ) {
            self.accountId = accountId
            self.balanceAmount = balanceAmount
            self.balanceCurrency = balanceCurrency
            self.lastUpdateDate = lastUpdateDate
            self.balanceType = balanceType
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Balance.BalanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE": .available
            case "LOCKED_IN": .lockedIn
            case "LOCKED_OUT": .lockedOut
            case "TOTAL": .total
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "AVAILABLE"
        case .lockedIn: "LOCKED_IN"
        case .lockedOut: "LOCKED_OUT"
        case .total: "TOTAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.Balance {
    public enum BalanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case lockedIn
        case lockedOut
        case total
        case other(String)
    }
}
