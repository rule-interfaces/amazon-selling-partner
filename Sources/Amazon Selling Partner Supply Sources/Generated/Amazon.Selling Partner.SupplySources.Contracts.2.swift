public import Amazon_Selling_Partner_Supply_Sources_Types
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

extension AmazonSellingPartnerSupplySourcesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SupplySources: SupplySources.Interface, Sendable {
        public protocol Interface {
            var status: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status { get }
            func list(
                _ query: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders, Amazon.`Selling Partner`.SupplySources.GetSupplySourcesResponse>
            func create(
                _ request: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Create
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders, Amazon.`Selling Partner`.SupplySources.CreateSupplySourceResponse>
            func get(
                supplySourceId: String
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders, Amazon.`Selling Partner`.SupplySources.SupplySource>
            func update(
                supplySourceId: String,
                _ request: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
            func archive(
                supplySourceId: String
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources: HTTP.Interface {}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "supplySources/2020-07-01/supplySources"
        HTTP.Query.form(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.GetSupplySourcesResponse.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.GetSupplySourcesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "supplySources/2020-07-01/supplySources"
        HTTP.Body.json(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.CreateSupplySourceResponse.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.CreateSupplySourceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "supplySources/2020-07-01/supplySources"
        \.supplySourceId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.SupplySource.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.SupplySource.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "supplySources/2020-07-01/supplySources"
        \.supplySourceId
        HTTP.Body.json(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.ErrorList.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.ErrorList.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "supplySources/2020-07-01/supplySources"
        \.supplySourceId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.ErrorList.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.ErrorList.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources {
    public enum Request {}
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(nextPageToken: String? = nil, pageSize: Int64? = nil) {
            self.nextPageToken = nextPageToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("supplySourceCode")
        public var supplySourceCode: String
        public var alias: String
        public var address: Amazon.`Selling Partner`.SupplySources.Address

        public init(supplySourceCode: String, alias: String, address: Amazon.`Selling Partner`.SupplySources.Address) {
            self.supplySourceCode = supplySourceCode
            self.alias = alias
            self.address = address
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var configuration: Amazon.`Selling Partner`.SupplySources.SupplySourceConfiguration?
        public var capabilities: Amazon.`Selling Partner`.SupplySources.SupplySourceCapabilities?

        @inline(never)
        public init(
            alias: String? = nil,
            configuration: Amazon.`Selling Partner`.SupplySources.SupplySourceConfiguration? = nil,
            capabilities: Amazon.`Selling Partner`.SupplySources.SupplySourceCapabilities? = nil
        ) {
            self.alias = alias
            self.configuration = configuration
            self.capabilities = capabilities
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources {
    public enum Reply {}
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply {
    public struct ArchiveHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders {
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

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders {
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

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders {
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

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders {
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

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders {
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
