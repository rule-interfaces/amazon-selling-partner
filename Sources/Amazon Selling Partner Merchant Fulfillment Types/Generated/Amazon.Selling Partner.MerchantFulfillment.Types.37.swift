import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileContents: Hashable, Sendable, JSON.Coded {
        @Named("Contents")
        public var contents: String
        @Named("FileType")
        public var fileType: Amazon.`Selling Partner`.MerchantFulfillment.FileContents.FileType
        @Named("Checksum")
        public var checksum: String

        public init(contents: String, fileType: Amazon.`Selling Partner`.MerchantFulfillment.FileContents.FileType, checksum: String) {
            self.contents = contents
            self.fileType = fileType
            self.checksum = checksum
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.FileContents.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/pdf": .applicationPdf
            case "application/zpl": .applicationZpl
            case "image/png": .imagePng
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationPdf: "application/pdf"
        case .applicationZpl: "application/zpl"
        case .imagePng: "image/png"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.FileContents {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationPdf
        case applicationZpl
        case imagePng
        case other(String)
    }
}
