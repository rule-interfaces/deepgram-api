public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsV1ResponseTtsModelsMetadata: Hashable, Sendable, JSON.Coded {
        public var accent: String?
        public var age: String?
        public var color: String?
        public var image: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sample: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tags: [String]?
        public var useCases: [String]?

        public init(
            accent: String? = nil,
            age: String? = nil,
            color: String? = nil,
            image: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sample: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tags: [String]? = nil,
            useCases: [String]? = nil
        ) {
            self.accent = accent
            self.age = age
            self.color = color
            self.image = image
            self.sample = sample
            self.tags = tags
            self.useCases = useCases
        }
    }
}
