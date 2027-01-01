public import Amazon_Selling_Partner_Catalog_Items_Types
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

extension AmazonSellingPartnerCatalogItemsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.CatalogItems.ItemSearchResults>
            func get(
                asin: String,
                _ query: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.CatalogItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.CatalogItems.Item>
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "catalog/2022-04-01/items"
        HTTP.Query.form(AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.CatalogItems.ItemSearchResults.Codec>
            >,
            Amazon.`Selling Partner`.CatalogItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.CatalogItems.ItemSearchResults.coder)
            ),
            or: Amazon.`Selling Partner`.CatalogItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "catalog/2022-04-01/items"
        \.asin
        HTTP.Query.form(AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.CatalogItems.Item.Codec>
            >,
            Amazon.`Selling Partner`.CatalogItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.CatalogItems.Item.coder)),
            or: Amazon.`Selling Partner`.CatalogItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>
        public var identifiers: Amazon.`Selling Partner`.CatalogItems.Joined<String>?
        @Named("identifiersType")
        public var identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>?
        public var locale: String?
        @Named("sellerId")
        public var sellerId: String?
        public var keywords: Amazon.`Selling Partner`.CatalogItems.Joined<String>?
        @Named("brandNames")
        public var brandNames: Amazon.`Selling Partner`.CatalogItems.Joined<String>?
        @Named("classificationIds")
        public var classificationIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("keywordsLocale")
        public var keywordsLocale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
            identifiers: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
            identifiersType: AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
            includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
            locale: String? = nil,
            sellerId: String? = nil,
            keywords: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
            brandNames: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
            classificationIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            keywordsLocale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.identifiers = identifiers
            self.identifiersType = identifiersType
            self.includedData = includedData
            self.locale = locale
            self.sellerId = sellerId
            self.keywords = keywords
            self.brandNames = brandNames
            self.classificationIds = classificationIds
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.keywordsLocale = keywordsLocale
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>?
        public var locale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.CatalogItems.Joined<String>,
            includedData: Amazon.`Selling Partner`.CatalogItems.Joined<AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil,
            locale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.includedData = includedData
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IdentifiersType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery {
    public enum IdentifiersType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asin = "ASIN"
        case ean = "EAN"
        case gtin = "GTIN"
        case isbn = "ISBN"
        case jan = "JAN"
        case minsan = "MINSAN"
        case sku = "SKU"
        case upc = "UPC"
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attributes
        case classifications
        case dimensions
        case identifiers
        case images
        case productTypes
        case relationships
        case salesRanks
        case summaries
        case vendorDetails
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.ListHeaders {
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

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attributes
        case classifications
        case dimensions
        case identifiers
        case images
        case productTypes
        case relationships
        case salesRanks
        case summaries
        case vendorDetails
    }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCatalogItemsContracts.API.Items.Reply.GetHeaders {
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
