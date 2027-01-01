import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String
        public var status: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction.Status
        @Named("testCaseData")
        public var testCaseData: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TestCaseData?

        public init(
            transactionId: String,
            status: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction.Status,
            testCaseData: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TestCaseData? = nil
        ) {
            self.transactionId = transactionId
            self.status = status
            self.testCaseData = testCaseData
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAILURE": .failure
            case "PROCESSING": .processing
            case "SUCCESS": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failure: "FAILURE"
        case .processing: "PROCESSING"
        case .success: "SUCCESS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failure
        case processing
        case success
        case other(String)
    }
}
