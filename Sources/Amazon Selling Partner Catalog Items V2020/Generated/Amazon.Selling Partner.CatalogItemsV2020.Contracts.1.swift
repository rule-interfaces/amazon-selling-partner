public import Amazon_Selling_Partner_Catalog_Items_V2020_Types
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

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.CatalogItemsV2020.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.CatalogItemsV2020.ItemSearchResults>
            func get(
                asin: String,
                _ query: AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.CatalogItemsV2020.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.CatalogItemsV2020.Item>
        }
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "catalog/2020-12-01/items"
        HTTP.Query.form(AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.CatalogItemsV2020.ItemSearchResults.Codec>
            >,
            Amazon.`Selling Partner`.CatalogItemsV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.CatalogItemsV2020.ItemSearchResults.coder)
            ),
            or: Amazon.`Selling Partner`.CatalogItemsV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "catalog/2020-12-01/items"
        \.asin
        HTTP.Query.form(AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.CatalogItemsV2020.Item.Codec>
            >,
            Amazon.`Selling Partner`.CatalogItemsV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.CatalogItemsV2020.Item.coder)),
            or: Amazon.`Selling Partner`.CatalogItemsV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var keywords: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.IncludedData>?
        @Named("brandNames")
        public var brandNames: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>?
        @Named("classificationIds")
        public var classificationIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("keywordsLocale")
        public var keywordsLocale: String?
        public var locale: String?

        public init(
            keywords: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>,
            marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>,
            includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.IncludedData>? = nil,
            brandNames: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>? = nil,
            classificationIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            keywordsLocale: String? = nil,
            locale: String? = nil
        ) {
            self.keywords = keywords
            self.marketplaceIds = marketplaceIds
            self.includedData = includedData
            self.brandNames = brandNames
            self.classificationIds = classificationIds
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.keywordsLocale = keywordsLocale
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.IncludedData>?
        public var locale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<String>,
            includedData: Amazon.`Selling Partner`.CatalogItemsV2020.Joined<AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.IncludedData>? = nil,
            locale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.includedData = includedData
            self.locale = locale
        }
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identifiers
        case images
        case productTypes
        case salesRanks
        case summaries
        case variations
        case vendorDetails
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.ListHeaders {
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

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attributes
        case identifiers
        case images
        case productTypes
        case salesRanks
        case summaries
        case variations
        case vendorDetails
    }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCatalogItemsV2020Contracts.API.Items.Reply.GetHeaders {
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
