public import Amazon_Selling_Partner_Easy_Ship_Types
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

extension AmazonSellingPartnerEasyShipContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Package: Package.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders, Amazon.`Selling Partner`.EasyShip.Package>
            func create(
                _ request: AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create
            ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders, Amazon.`Selling Partner`.EasyShip.Package>
            func update(
                _ request: AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update
            ) async throws(Amazon.`Selling Partner`.EasyShip.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders, Amazon.`Selling Partner`.EasyShip.Packages>
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package: HTTP.Interface {}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "easyShip/2022-03-23/package"
        HTTP.Query.form(AmazonSellingPartnerEasyShipContracts.API.Package.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.EasyShip.Package.Codec>
            >,
            Amazon.`Selling Partner`.EasyShip.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.EasyShip.Package.coder)),
            or: Amazon.`Selling Partner`.EasyShip.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "easyShip/2022-03-23/package"
        HTTP.Body.json(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.EasyShip.Package.Codec>
            >,
            Amazon.`Selling Partner`.EasyShip.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.EasyShip.Package.coder)),
            or: Amazon.`Selling Partner`.EasyShip.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "easyShip/2022-03-23/package"
        HTTP.Body.json(AmazonSellingPartnerEasyShipContracts.API.Package.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.EasyShip.Packages.Codec>
            >,
            Amazon.`Selling Partner`.EasyShip.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.EasyShip.Packages.coder)),
            or: Amazon.`Selling Partner`.EasyShip.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package {
    public enum Request {}
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(amazonOrderId: String, marketplaceId: String) {
            self.amazonOrderId = amazonOrderId
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("packageDetails")
        public var packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails

        public init(amazonOrderId: String, marketplaceId: String, packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails) {
            self.amazonOrderId = amazonOrderId
            self.marketplaceId = marketplaceId
            self.packageDetails = packageDetails
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("updatePackageDetailsList")
        public var updatePackageDetailsList: [Amazon.`Selling Partner`.EasyShip.UpdatePackageDetails]

        public init(marketplaceId: String, updatePackageDetailsList: [Amazon.`Selling Partner`.EasyShip.UpdatePackageDetails]) {
            self.marketplaceId = marketplaceId
            self.updatePackageDetailsList = updatePackageDetailsList
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package {
    public enum Reply {}
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.GetHeaders {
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

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.CreateHeaders {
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

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerEasyShipContracts.API.Package.Reply.UpdateHeaders {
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
