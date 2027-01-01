import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaInput: Hashable, Sendable, JSON.Coded {
        @Named("mediaType")
        public var mediaType: Amazon.`Selling Partner`.APlusContent.MediaInput.MediaType
        @Named("uploadDestinationId")
        public var uploadDestinationId: String?
        @Named("mediaId")
        public var mediaId: String?
        public var title: String?

        public init(mediaType: Amazon.`Selling Partner`.APlusContent.MediaInput.MediaType, uploadDestinationId: String? = nil, mediaId: String? = nil, title: String? = nil) {
            self.mediaType = mediaType
            self.uploadDestinationId = uploadDestinationId
            self.mediaId = mediaId
            self.title = title
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.MediaInput.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIDEO": .video
            case "IMAGE": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "VIDEO"
        case .image: "IMAGE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.APlusContent.MediaInput {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case image
        case other(String)
    }
}
