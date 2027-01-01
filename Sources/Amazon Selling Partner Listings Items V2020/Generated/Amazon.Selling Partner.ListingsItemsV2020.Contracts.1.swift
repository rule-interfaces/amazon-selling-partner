public import Amazon_Selling_Partner_Listings_Items_V2020_Types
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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerListingsItemsV2020Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func replace(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery,
                _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace
            ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
            func update(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery,
                _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update
            ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
            func delete(
                sellerId: String,
                sku: String,
                _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery
            ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items: HTTP.Interface {}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "listings/2020-09-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery.self)
        HTTP.Body.json(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItemsV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItemsV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "listings/2020-09-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItemsV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItemsV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "listings/2020-09-01/items"
        \.sellerId
        \.sku
        HTTP.Query.form(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery.self).minimum(1, "marketplaceIds") { $0.marketplaceIds.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Codec>
            >,
            Amazon.`Selling Partner`.ListingsItemsV2020.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.coder)
            ),
            or: Amazon.`Selling Partner`.ListingsItemsV2020.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items {
    public enum Request {}
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>, issueLocale: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.Requirements?

        public init(productType: String, attributes: JSON, requirements: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.Requirements? = nil) {
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>, issueLocale: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("productType")
        public var productType: String
        public var patches: [Amazon.`Selling Partner`.ListingsItemsV2020.PatchOperation]

        public init(productType: String, patches: [Amazon.`Selling Partner`.ListingsItemsV2020.PatchOperation]) {
            self.productType = productType
            self.patches = patches
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>
        @Named("issueLocale")
        public var issueLocale: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>, issueLocale: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.issueLocale = issueLocale
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items {
    public enum Reply {}
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.Requirements {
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

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace {
    public enum Requirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listing
        case listingProductOnly
        case listingOfferOnly
        case other(String)
    }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders {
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

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders {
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
