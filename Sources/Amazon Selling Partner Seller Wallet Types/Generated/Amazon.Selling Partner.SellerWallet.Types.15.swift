import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionAccount: Hashable, Sendable, JSON.Coded {
        @Named("bankName")
        public var bankName: String
        @Named("bankAccountNumberFormat")
        public var bankAccountNumberFormat: Amazon.`Selling Partner`.SellerWallet.TransactionAccount.BankAccountNumberFormat
        @Named("bankAccountCurrency")
        public var bankAccountCurrency: String
        @Named("accountId")
        public var accountId: String?
        @Named("bankAccountHolderName")
        public var bankAccountHolderName: String?
        @Named("bankAccountNumberTail")
        public var bankAccountNumberTail: String?
        @Named("bankAccountCountryCode")
        public var bankAccountCountryCode: String?

        public init(
            bankName: String,
            bankAccountNumberFormat: Amazon.`Selling Partner`.SellerWallet.TransactionAccount.BankAccountNumberFormat,
            bankAccountCurrency: String,
            accountId: String? = nil,
            bankAccountHolderName: String? = nil,
            bankAccountNumberTail: String? = nil,
            bankAccountCountryCode: String? = nil
        ) {
            self.bankName = bankName
            self.bankAccountNumberFormat = bankAccountNumberFormat
            self.bankAccountCurrency = bankAccountCurrency
            self.accountId = accountId
            self.bankAccountHolderName = bankAccountHolderName
            self.bankAccountNumberTail = bankAccountNumberTail
            self.bankAccountCountryCode = bankAccountCountryCode
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransactionAccount.BankAccountNumberFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IBAN": .iban
            case "BBAN": .bban
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iban: "IBAN"
        case .bban: "BBAN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.TransactionAccount {
    public enum BankAccountNumberFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iban
        case bban
        case other(String)
    }
}
