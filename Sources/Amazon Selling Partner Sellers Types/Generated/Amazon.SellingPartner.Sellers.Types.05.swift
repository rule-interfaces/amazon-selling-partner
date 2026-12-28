import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceParticipationList")
        public var marketplaceParticipationList: [Amazon.SellingPartner.Sellers.MarketplaceParticipation]
        @Named("businessType")
        public var businessType: Amazon.SellingPartner.Sellers.Account.BusinessType
        @Named("sellingPlan")
        public var sellingPlan: Amazon.SellingPartner.Sellers.Account.SellingPlan
        public var business: Amazon.SellingPartner.Sellers.Business?
        @Named("primaryContact")
        public var primaryContact: Amazon.SellingPartner.Sellers.PrimaryContact?

        public init(
            marketplaceParticipationList: [Amazon.SellingPartner.Sellers.MarketplaceParticipation],
            businessType: Amazon.SellingPartner.Sellers.Account.BusinessType,
            sellingPlan: Amazon.SellingPartner.Sellers.Account.SellingPlan,
            business: Amazon.SellingPartner.Sellers.Business? = nil,
            primaryContact: Amazon.SellingPartner.Sellers.PrimaryContact? = nil
        ) {
            self.marketplaceParticipationList = marketplaceParticipationList
            self.businessType = businessType
            self.sellingPlan = sellingPlan
            self.business = business
            self.primaryContact = primaryContact
        }
    }
}

extension Amazon.SellingPartner.Sellers.Account.BusinessType {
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

extension Amazon.SellingPartner.Sellers.Account.SellingPlan {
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

extension Amazon.SellingPartner.Sellers.Account {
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

extension Amazon.SellingPartner.Sellers.Account {
    public enum SellingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case professional
        case individual
        case other(String)
    }
}
