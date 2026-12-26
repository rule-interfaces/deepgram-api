public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectBalancesV1Response: Hashable, Sendable, JSON.Coded {
        public var balances: [Deepgram.ListProjectBalancesV1ResponseBalancesItems]?

        public init(balances: [Deepgram.ListProjectBalancesV1ResponseBalancesItems]? = nil) {
            self.balances = balances
        }
    }
}
