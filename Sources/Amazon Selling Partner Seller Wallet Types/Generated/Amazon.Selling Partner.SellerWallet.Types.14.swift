import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferSchedule: Hashable, Sendable, JSON.Coded {
        @Named("transferScheduleId")
        public var transferScheduleId: String
        @Named("transactionType")
        public var transactionType: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransactionType
        @Named("transactionDestinationAccount")
        public var transactionDestinationAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount
        @Named("transferScheduleStatus")
        public var transferScheduleStatus: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransferScheduleStatus
        @Named("transferScheduleInformation")
        public var transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation
        @Named("transferScheduleFailures")
        public var transferScheduleFailures: [Amazon.`Selling Partner`.SellerWallet.TransferScheduleFailures]
        @Named("transactionSourceAccount")
        public var transactionSourceAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount?
        @Named("paymentPreference")
        public var paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference?

        public init(
            transferScheduleId: String,
            transactionType: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransactionType,
            transactionDestinationAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount,
            transferScheduleStatus: Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransferScheduleStatus,
            transferScheduleInformation: Amazon.`Selling Partner`.SellerWallet.TransferScheduleInformation,
            transferScheduleFailures: [Amazon.`Selling Partner`.SellerWallet.TransferScheduleFailures],
            transactionSourceAccount: Amazon.`Selling Partner`.SellerWallet.TransactionAccount? = nil,
            paymentPreference: Amazon.`Selling Partner`.SellerWallet.PaymentPreference? = nil
        ) {
            self.transferScheduleId = transferScheduleId
            self.transactionType = transactionType
            self.transactionDestinationAccount = transactionDestinationAccount
            self.transferScheduleStatus = transferScheduleStatus
            self.transferScheduleInformation = transferScheduleInformation
            self.transferScheduleFailures = transferScheduleFailures
            self.transactionSourceAccount = transactionSourceAccount
            self.paymentPreference = paymentPreference
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransferSchedule.TransferScheduleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "EXPIRED": .expired
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .expired: "EXPIRED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransferSchedule {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransferSchedule {
    public enum TransferScheduleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case expired
        case deleted
        case other(String)
    }
}
