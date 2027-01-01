import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String
        public var status: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction.Status
        public var errors: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.ErrorList?

        public init(
            transactionId: String,
            status: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction.Status,
            errors: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.ErrorList? = nil
        ) {
            self.transactionId = transactionId
            self.status = status
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction.Status {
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failure
        case processing
        case success
        case other(String)
    }
}
