public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        @Named("transactionId")
        public var transactionId: String
        @Named("transactionType")
        public var transactionType: Amazon.SellingPartner.SellerWallet.Transaction.TransactionType
        @Named("transactionStatus")
        public var transactionStatus: Amazon.SellingPartner.SellerWallet.Transaction.TransactionStatus
        @Named("transactionRequestDate")
        public var transactionRequestDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdateDate")
        public var lastUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("transactionRequesterSource")
        public var transactionRequesterSource: String
        @Named("transactionDescription")
        public var transactionDescription: String
        @Named("transactionDestinationAccount")
        public var transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount
        @Named("transactionRequestAmount")
        public var transactionRequestAmount: Amazon.SellingPartner.SellerWallet.Currency
        @Named("transferRateDetails")
        public var transferRateDetails: Amazon.SellingPartner.SellerWallet.TransferRatePreview
        @Named("expectedCompletionDate")
        public var expectedCompletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("transactionActualCompletionDate")
        public var transactionActualCompletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("requesterName")
        public var requesterName: String?
        @Named("transactionSourceAccount")
        public var transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount?
        @Named("transactionFinalAmount")
        public var transactionFinalAmount: Amazon.SellingPartner.SellerWallet.Currency?
        @Named("transactionFailureReason")
        public var transactionFailureReason: String?

        @inline(never)
        public init(
            accountId: String,
            transactionId: String,
            transactionType: Amazon.SellingPartner.SellerWallet.Transaction.TransactionType,
            transactionStatus: Amazon.SellingPartner.SellerWallet.Transaction.TransactionStatus,
            transactionRequestDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            transactionRequesterSource: String,
            transactionDescription: String,
            transactionDestinationAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount,
            transactionRequestAmount: Amazon.SellingPartner.SellerWallet.Currency,
            transferRateDetails: Amazon.SellingPartner.SellerWallet.TransferRatePreview,
            expectedCompletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transactionActualCompletionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requesterName: String? = nil,
            transactionSourceAccount: Amazon.SellingPartner.SellerWallet.TransactionAccount? = nil,
            transactionFinalAmount: Amazon.SellingPartner.SellerWallet.Currency? = nil,
            transactionFailureReason: String? = nil
        ) {
            self.accountId = accountId
            self.transactionId = transactionId
            self.transactionType = transactionType
            self.transactionStatus = transactionStatus
            self.transactionRequestDate = transactionRequestDate
            self.lastUpdateDate = lastUpdateDate
            self.transactionRequesterSource = transactionRequesterSource
            self.transactionDescription = transactionDescription
            self.transactionDestinationAccount = transactionDestinationAccount
            self.transactionRequestAmount = transactionRequestAmount
            self.transferRateDetails = transferRateDetails
            self.expectedCompletionDate = expectedCompletionDate
            self.transactionActualCompletionDate = transactionActualCompletionDate
            self.requesterName = requesterName
            self.transactionSourceAccount = transactionSourceAccount
            self.transactionFinalAmount = transactionFinalAmount
            self.transactionFailureReason = transactionFailureReason
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.Transaction.TransactionType {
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

extension Amazon.SellingPartner.SellerWallet.Transaction.TransactionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPIRED": .expired
            case "FAILED": .failed
            case "FAILED_CREDITS_APPLIED": .failedCreditsApplied
            case "IN_PROGRESS": .inProgress
            case "PENDING_USER_APPROVAL": .pendingUserApproval
            case "SUCCESSFUL": .successful
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "EXPIRED"
        case .failed: "FAILED"
        case .failedCreditsApplied: "FAILED_CREDITS_APPLIED"
        case .inProgress: "IN_PROGRESS"
        case .pendingUserApproval: "PENDING_USER_APPROVAL"
        case .successful: "SUCCESSFUL"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.Transaction {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}

extension Amazon.SellingPartner.SellerWallet.Transaction {
    public enum TransactionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case failed
        case failedCreditsApplied
        case inProgress
        case pendingUserApproval
        case successful
        case other(String)
    }
}
