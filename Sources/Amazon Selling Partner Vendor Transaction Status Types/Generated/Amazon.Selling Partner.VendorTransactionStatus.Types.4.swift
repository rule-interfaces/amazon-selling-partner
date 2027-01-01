import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorTransactionStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String
        public var status: Amazon.`Selling Partner`.VendorTransactionStatus.Transaction.Status
        public var errors: [Amazon.`Selling Partner`.VendorTransactionStatus.Error]?

        public init(transactionId: String, status: Amazon.`Selling Partner`.VendorTransactionStatus.Transaction.Status, errors: [Amazon.`Selling Partner`.VendorTransactionStatus.Error]? = nil) {
            self.transactionId = transactionId
            self.status = status
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.Transaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Failure": .failure
            case "Processing": .processing
            case "Success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failure: "Failure"
        case .processing: "Processing"
        case .success: "Success"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failure
        case processing
        case success
        case other(String)
    }
}
