public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseMetadataDiarizeInfo: Hashable, Sendable, JSON.Coded {
        public var modelUuid: String
        public var arch: String

        public init(modelUuid: String, arch: String) {
            self.modelUuid = modelUuid
            self.arch = arch
        }
    }
}
