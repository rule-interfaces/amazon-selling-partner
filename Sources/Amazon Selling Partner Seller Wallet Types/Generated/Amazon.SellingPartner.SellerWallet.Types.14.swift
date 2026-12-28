import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferSchedule: Hashable, Sendable, JSON.Coded {
        @Named("transferScheduleId")
        public var transferScheduleId: String
        @Named("transactionType")
        public var transactionType: Amazon.SellingPartner.SellerWallet.TransferSchedule.TransactionType
        @Named("transactionDestinationAccount")
        public var transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount
        @Named("transferScheduleStatus")
        public var transferScheduleStatus: Amazon.SellingPartner.SellerWallet.TransferSchedule.TransferScheduleStatus
        @Named("transferScheduleInformation")
        public var transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation
        @Named("transferScheduleFailures")
        public var transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures]
        @Named("transactionSourceAccount")
        public var transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount?
        @Named("paymentPreference")
        public var paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference?

        public init(
            transferScheduleId: String,
            transactionType: Amazon.SellingPartner.SellerWallet.TransferSchedule.TransactionType,
            transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount,
            transferScheduleStatus: Amazon.SellingPartner.SellerWallet.TransferSchedule.TransferScheduleStatus,
            transferScheduleInformation: Amazon.SellingPartner.SellerWallet.TransferScheduleInformation,
            transferScheduleFailures: [Amazon.SellingPartner.SellerWallet.TransferScheduleFailures],
            transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount? = nil,
            paymentPreference: Amazon.SellingPartner.SellerWallet.PaymentPreference? = nil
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

extension Amazon.SellingPartner.SellerWallet.TransferSchedule.TransactionType {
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

extension Amazon.SellingPartner.SellerWallet.TransferSchedule.TransferScheduleStatus {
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

extension Amazon.SellingPartner.SellerWallet.TransferSchedule {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Amazon.SellingPartner.SellerWallet.TransferSchedule {
    public enum TransferScheduleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case expired
        case deleted
        case other(String)
    }
}
