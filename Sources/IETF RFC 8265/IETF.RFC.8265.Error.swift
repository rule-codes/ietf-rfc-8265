public import IETF_RFC_8264

extension IETF.RFC.`8265` {

    public enum Error: Swift.Error, Equatable {

        case empty

        case freeform(IETF.RFC.`8264`.Error)
    }
}

extension IETF.RFC.`8265`.Error: Swift.Hashable {}
