import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceParticipationList")
        public var marketplaceParticipationList: [Amazon.`Selling Partner`.Sellers.MarketplaceParticipation]
        @Named("businessType")
        public var businessType: Amazon.`Selling Partner`.Sellers.Account.BusinessType
        @Named("sellingPlan")
        public var sellingPlan: Amazon.`Selling Partner`.Sellers.Account.SellingPlan
        public var business: Amazon.`Selling Partner`.Sellers.Business?
        @Named("primaryContact")
        public var primaryContact: Amazon.`Selling Partner`.Sellers.PrimaryContact?

        public init(
            marketplaceParticipationList: [Amazon.`Selling Partner`.Sellers.MarketplaceParticipation],
            businessType: Amazon.`Selling Partner`.Sellers.Account.BusinessType,
            sellingPlan: Amazon.`Selling Partner`.Sellers.Account.SellingPlan,
            business: Amazon.`Selling Partner`.Sellers.Business? = nil,
            primaryContact: Amazon.`Selling Partner`.Sellers.PrimaryContact? = nil
        ) {
            self.marketplaceParticipationList = marketplaceParticipationList
            self.businessType = businessType
            self.sellingPlan = sellingPlan
            self.business = business
            self.primaryContact = primaryContact
        }
    }
}

extension Amazon.`Selling Partner`.Sellers.Account.BusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHARITY": .charity
            case "CRAFTSMAN": .craftsman
            case "NATURAL_PERSON_COMPANY": .naturalPersonCompany
            case "PUBLIC_LISTED": .publicListed
            case "PRIVATE_LIMITED": .privateLimited
            case "SOLE_PROPRIETORSHIP": .soleProprietorship
            case "STATE_OWNED": .stateOwned
            case "INDIVIDUAL": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charity: "CHARITY"
        case .craftsman: "CRAFTSMAN"
        case .naturalPersonCompany: "NATURAL_PERSON_COMPANY"
        case .publicListed: "PUBLIC_LISTED"
        case .privateLimited: "PRIVATE_LIMITED"
        case .soleProprietorship: "SOLE_PROPRIETORSHIP"
        case .stateOwned: "STATE_OWNED"
        case .individual: "INDIVIDUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Sellers.Account.SellingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROFESSIONAL": .professional
            case "INDIVIDUAL": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .professional: "PROFESSIONAL"
        case .individual: "INDIVIDUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Sellers.Account {
    public enum BusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charity
        case craftsman
        case naturalPersonCompany
        case publicListed
        case privateLimited
        case soleProprietorship
        case stateOwned
        case individual
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Sellers.Account {
    public enum SellingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case professional
        case individual
        case other(String)
    }
}
