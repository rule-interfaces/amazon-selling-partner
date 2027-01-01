public import Amazon_Selling_Partner_Listings_Items_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerListingsItemsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func get(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.ListingsItems.Item>
            func replace(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery,
                _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace
            ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
            func update(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery,
                _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update
            ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
            func delete(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery
            ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
            func list(
                sellerId: String,
                _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.ListingsItems.ItemSearchResults>
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "listings/2021-08-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItems.Item.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItems.Item.coder)),
            or: Amazon.`Selling Partner`.ListingsItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "listings/2021-08-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.self)
        HTTP.Body.json(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "listings/2021-08-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "listings/2021-08-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery.self).minimum(1, "marketplaceIds") { $0.marketplaceIds.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "listings/2021-08-01/items"
        \.sellerId
        HTTP.Query.form(AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItems.ItemSearchResults.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItems.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItems.ItemSearchResults.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItems.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
            issueLocale: String? = nil,
            includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
            self.includedData = includedData
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>?
        public var mode: String?
        @Named("issueLocale")
        public var issueLocale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
            includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>? = nil,
            mode: String? = nil,
            issueLocale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.includedData = includedData
            self.mode = mode
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements?

        public init(productType: String, attributes: JSON, requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements? = nil) {
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>?
        public var mode: String?
        @Named("issueLocale")
        public var issueLocale: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
            includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>? = nil,
            mode: String? = nil,
            issueLocale: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.includedData = includedData
            self.mode = mode
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("productType")
        public var productType: String
        public var patches: [Amazon.`Selling Partner`.ListingsItems.PatchOperation]

        public init(productType: String, patches: [Amazon.`Selling Partner`.ListingsItems.PatchOperation]) {
            self.productType = productType
            self.patches = patches
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>, issueLocale: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?
        @Named("includedData")
        public var includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IncludedData>?
        public var identifiers: Amazon.`Selling Partner`.ListingsItems.Joined<String>?
        @Named("identifiersType")
        public var identifiersType: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IdentifiersType?
        @Named("variationParentSku")
        public var variationParentSku: String?
        @Named("packageHierarchySku")
        public var packageHierarchySku: String?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedAfter")
        public var lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBefore")
        public var lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("withIssueSeverity")
        public var withIssueSeverity: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithIssueSeverity>?
        @Named("withStatus")
        public var withStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithStatus>?
        @Named("withoutStatus")
        public var withoutStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithoutStatus>?
        @Named("sortBy")
        public var sortBy: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortOrder?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
            issueLocale: String? = nil,
            includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
            identifiers: Amazon.`Selling Partner`.ListingsItems.Joined<String>? = nil,
            identifiersType: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
            variationParentSku: String? = nil,
            packageHierarchySku: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withIssueSeverity: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithIssueSeverity>? = nil,
            withStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithStatus>? = nil,
            withoutStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithoutStatus>? = nil,
            sortBy: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
            sortOrder: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
            self.includedData = includedData
            self.identifiers = identifiers
            self.identifiersType = identifiersType
            self.variationParentSku = variationParentSku
            self.packageHierarchySku = packageHierarchySku
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.lastUpdatedAfter = lastUpdatedAfter
            self.lastUpdatedBefore = lastUpdatedBefore
            self.withIssueSeverity = withIssueSeverity
            self.withStatus = withStatus
            self.withoutStatus = withoutStatus
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case summaries
        case attributes
        case issues
        case offers
        case fulfillmentAvailability
        case procurement
        case relationships
        case productTypes
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders {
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

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identifiers
        case issues
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LISTING": .listing
            case "LISTING_PRODUCT_ONLY": .listingProductOnly
            case "LISTING_OFFER_ONLY": .listingOfferOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listing: "LISTING"
        case .listingProductOnly: "LISTING_PRODUCT_ONLY"
        case .listingOfferOnly: "LISTING_OFFER_ONLY"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace {
    public enum Requirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listing
        case listingProductOnly
        case listingOfferOnly
        case other(String)
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders {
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

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identifiers
        case issues
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders {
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

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IncludedData {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IdentifiersType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithIssueSeverity {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithoutStatus {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum IncludedData: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case summaries
        case attributes
        case issues
        case offers
        case fulfillmentAvailability
        case procurement
        case relationships
        case productTypes
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum IdentifiersType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asin = "ASIN"
        case ean = "EAN"
        case fnsku = "FNSKU"
        case gtin = "GTIN"
        case isbn = "ISBN"
        case jan = "JAN"
        case minsan = "MINSAN"
        case sku = "SKU"
        case upc = "UPC"
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum WithIssueSeverity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case warning = "WARNING"
        case error = "ERROR"
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum WithStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buyable = "BUYABLE"
        case discoverable = "DISCOVERABLE"
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum WithoutStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buyable = "BUYABLE"
        case discoverable = "DISCOVERABLE"
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sku
        case createdDate
        case lastUpdatedDate
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders {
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
