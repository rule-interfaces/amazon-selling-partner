public import Amazon_Selling_Partner_A_Plus_Content_Types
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asins: Asins.Interface, Sendable {
        public protocol Interface {
            func list(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders,
                    Amazon.`Selling Partner`.APlusContent.ListContentDocumentAsinRelationsResponse
                >
            func replace(
                contentReferenceKey: String,
                _ query: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ReplaceQuery,
                _ request: AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.Replace
            ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders,
                    Amazon.`Selling Partner`.APlusContent.PostContentDocumentAsinRelationsResponse
                >
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins: HTTP.Interface {}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        "asins"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.ListContentDocumentAsinRelationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.ListContentDocumentAsinRelationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aplus/2020-11-01/contentDocuments"
        \.contentReferenceKey
        "asins"
        HTTP.Query.form(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ReplaceQuery.self)
        HTTP.Body.json(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.APlusContent.PostContentDocumentAsinRelationsResponse.Codec>
            >,
            Amazon.`Selling Partner`.APlusContent.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.APlusContent.PostContentDocumentAsinRelationsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.APlusContent.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins {
    public enum Request {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("includedDataSet")
        public var includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<String>?
        @Named("asinSet")
        public var asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>?
        @Named("pageToken")
        public var pageToken: String?

        public init(
            marketplaceId: String,
            includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
            asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
            pageToken: String? = nil
        ) {
            self.marketplaceId = marketplaceId
            self.includedDataSet = includedDataSet
            self.asinSet = asinSet
            self.pageToken = pageToken
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("asinSet")
        public var asinSet: [String]

        public init(asinSet: [String]) {
            self.asinSet = asinSet
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins {
    public enum Reply {}
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders {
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

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders {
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
