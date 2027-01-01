public import Amazon_Selling_Partner_Product_Type_Definitions_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductTypes: ProductTypes.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.ProductTypeDefinitions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders, Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList>
            func get(
                productType: String,
                _ query: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.ProductTypeDefinitions.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders, Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeDefinition>
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes: HTTP.Interface {}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "definitions/2020-09-01/productTypes"
        HTTP.Query.form(AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList.Codec>
            >,
            Amazon.`Selling Partner`.ProductTypeDefinitions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeList.coder)
            ),
            or: Amazon.`Selling Partner`.ProductTypeDefinitions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "definitions/2020-09-01/productTypes"
        \.productType
        HTTP.Query.form(AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeDefinition.Codec>
            >,
            Amazon.`Selling Partner`.ProductTypeDefinitions.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ProductTypeDefinitions.ProductTypeDefinition.coder)
            ),
            or: Amazon.`Selling Partner`.ProductTypeDefinitions.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes {
    public enum Request {}
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>
        public var keywords: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>?
        @Named("itemName")
        public var itemName: String?
        public var locale: String?
        @Named("searchLocale")
        public var searchLocale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>,
            keywords: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>? = nil,
            itemName: String? = nil,
            locale: String? = nil,
            searchLocale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.keywords = keywords
            self.itemName = itemName
            self.locale = locale
            self.searchLocale = searchLocale
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>
        @Named("sellerId")
        public var sellerId: String?
        @Named("productTypeVersion")
        public var productTypeVersion: String?
        public var requirements: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Requirements?
        @Named("requirementsEnforced")
        public var requirementsEnforced: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.RequirementsEnforced?
        public var locale: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Locale?
        @Named("parentageLevel")
        public var parentageLevel: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.ParentageLevel?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ProductTypeDefinitions.Joined<String>,
            sellerId: String? = nil,
            productTypeVersion: String? = nil,
            requirements: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Requirements? = nil,
            requirementsEnforced: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.RequirementsEnforced? = nil,
            locale: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Locale? = nil,
            parentageLevel: AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.ParentageLevel? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.sellerId = sellerId
            self.productTypeVersion = productTypeVersion
            self.requirements = requirements
            self.requirementsEnforced = requirementsEnforced
            self.locale = locale
            self.parentageLevel = parentageLevel
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes {
    public enum Reply {}
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Requirements {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.RequirementsEnforced {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.Locale {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery.ParentageLevel {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery {
    public enum Requirements: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case listing = "LISTING"
        case listingProductOnly = "LISTING_PRODUCT_ONLY"
        case listingOfferOnly = "LISTING_OFFER_ONLY"
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery {
    public enum RequirementsEnforced: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enforced = "ENFORCED"
        case notEnforced = "NOT_ENFORCED"
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery {
    public enum Locale: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default` = "DEFAULT"
        case ar
        case arAe = "ar_AE"
        case de
        case deDe = "de_DE"
        case en
        case enAe = "en_AE"
        case enAu = "en_AU"
        case enCa = "en_CA"
        case enGb = "en_GB"
        case enIn = "en_IN"
        case enSg = "en_SG"
        case enUs = "en_US"
        case es
        case esEs = "es_ES"
        case esMx = "es_MX"
        case esUs = "es_US"
        case fr
        case frCa = "fr_CA"
        case frFr = "fr_FR"
        case it
        case itIt = "it_IT"
        case ja
        case jaJp = "ja_JP"
        case nl
        case nlNl = "nl_NL"
        case pl
        case plPl = "pl_PL"
        case pt
        case ptBr = "pt_BR"
        case ptPt = "pt_PT"
        case sv
        case svSe = "sv_SE"
        case tr
        case trTr = "tr_TR"
        case zh
        case zhCn = "zh_CN"
        case zhTw = "zh_TW"
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Request.GetQuery {
    public enum ParentageLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none = "NONE"
        case child = "CHILD"
        case parent = "PARENT"
    }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerProductTypeDefinitionsContracts.API.ProductTypes.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
