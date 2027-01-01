import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        @Named("bankAccountOwnershipType")
        public var bankAccountOwnershipType: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountOwnershipType
        @Named("accountCountryCode")
        public var accountCountryCode: String
        @Named("accountCurrency")
        public var accountCurrency: String
        @Named("bankAccountNumberTail")
        public var bankAccountNumberTail: String
        @Named("accountId")
        public var accountId: String?
        @Named("accountHolderName")
        public var accountHolderName: String?
        @Named("bankAccountNumberFormat")
        public var bankAccountNumberFormat: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountNumberFormat?
        @Named("bankName")
        public var bankName: String?
        @Named("routingNumber")
        public var routingNumber: String?
        @Named("bankNumberFormat")
        public var bankNumberFormat: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankNumberFormat?
        @Named("bankAccountHolderStatus")
        public var bankAccountHolderStatus: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountHolderStatus?

        public init(
            bankAccountOwnershipType: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountOwnershipType,
            accountCountryCode: String,
            accountCurrency: String,
            bankAccountNumberTail: String,
            accountId: String? = nil,
            accountHolderName: String? = nil,
            bankAccountNumberFormat: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountNumberFormat? = nil,
            bankName: String? = nil,
            routingNumber: String? = nil,
            bankNumberFormat: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankNumberFormat? = nil,
            bankAccountHolderStatus: Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountHolderStatus? = nil
        ) {
            self.bankAccountOwnershipType = bankAccountOwnershipType
            self.accountCountryCode = accountCountryCode
            self.accountCurrency = accountCurrency
            self.bankAccountNumberTail = bankAccountNumberTail
            self.accountId = accountId
            self.accountHolderName = accountHolderName
            self.bankAccountNumberFormat = bankAccountNumberFormat
            self.bankName = bankName
            self.routingNumber = routingNumber
            self.bankNumberFormat = bankNumberFormat
            self.bankAccountHolderStatus = bankAccountHolderStatus
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountNumberFormat {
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

extension Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountOwnershipType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THIRD_PARTY": .thirdParty
            case "SELF": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thirdParty: "THIRD_PARTY"
        case .`self`: "SELF"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount.BankNumberFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIC": .bic
            case "BASIC": .basic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bic: "BIC"
        case .basic: "BASIC"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount.BankAccountHolderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "UNDER_REVIEW": .underReview
            case "VERIFICATION_FAILED": .verificationFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .underReview: "UNDER_REVIEW"
        case .verificationFailed: "VERIFICATION_FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount {
    public enum BankAccountNumberFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iban
        case bban
        case other(String)
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount {
    public enum BankAccountOwnershipType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thirdParty
        case `self`
        case other(String)
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount {
    public enum BankNumberFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bic
        case basic
        case other(String)
    }
}

extension Amazon.`Selling Partner`.SellerWallet.BankAccount {
    public enum BankAccountHolderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case underReview
        case verificationFailed
        case other(String)
    }
}
