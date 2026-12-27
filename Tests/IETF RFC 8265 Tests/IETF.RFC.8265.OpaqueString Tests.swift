import IETF_RFC_8265
import Testing

enum `IETF.RFC.8265.OpaqueString Tests` {}

extension `IETF.RFC.8265.OpaqueString Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.8265.OpaqueString Tests`.Test.Unit {

    @Test
    func `the legal passwords of section 4.3 are enforced as the table says`() throws {
        #expect(try IETF.RFC.`8265`.OpaqueString("correct horse battery staple").value == "correct horse battery staple")
        #expect(try IETF.RFC.`8265`.OpaqueString("Correct Horse Battery Staple").value == "Correct Horse Battery Staple")
        #expect(try IETF.RFC.`8265`.OpaqueString("\u{03C0}\u{00DF}\u{00E5}").value == "\u{03C0}\u{00DF}\u{00E5}")
        #expect(try IETF.RFC.`8265`.OpaqueString("Jack of \u{2666}s").value == "Jack of \u{2666}s")
        #expect(try IETF.RFC.`8265`.OpaqueString("foo\u{1680}bar").value == "foo bar")
    }

    @Test
    func `case differs and canonical equivalents are equal`() throws {
        #expect(
            try IETF.RFC.`8265`.OpaqueString("correct horse battery staple")
                != IETF.RFC.`8265`.OpaqueString("Correct Horse Battery Staple")
        )
        let decomposed = try IETF.RFC.`8265`.OpaqueString("a\u{030A}")
        #expect(Array(decomposed.value.utf8) == Array("\u{00E5}".utf8))
        #expect(decomposed == (try IETF.RFC.`8265`.OpaqueString("\u{00E5}")))
        #expect(Set([decomposed, try IETF.RFC.`8265`.OpaqueString("\u{00E5}")]).count == 1)
    }

    @Test
    func `compatibility and fullwidth code points are kept`() throws {
        #expect(Array(try IETF.RFC.`8265`.OpaqueString("\u{2168}").value.utf8) == Array("\u{2168}".utf8))
        #expect(Array(try IETF.RFC.`8265`.OpaqueString("\u{FF21}").value.utf8) == Array("\u{FF21}".utf8))
    }
}

extension `IETF.RFC.8265.OpaqueString Tests`.Test.`Edge Case` {

    @Test
    func `the illegal passwords of section 4.3 are refused`() {
        #expect(throws: IETF.RFC.`8265`.Error.empty) { try IETF.RFC.`8265`.OpaqueString("") }
        #expect(throws: IETF.RFC.`8265`.Error.freeform(.disallowed("\u{0009}"))) {
            try IETF.RFC.`8265`.OpaqueString("my cat is a \u{0009}by")
        }
    }

    @Test
    func `every printable ASCII character is kept and every ASCII control is refused`() throws {
        let printable = String(String.UnicodeScalarView((0x20...0x7E).map { Unicode.Scalar(UInt8($0)) }))
        #expect(try IETF.RFC.`8265`.OpaqueString(printable).value == printable)
        for value in Array(UInt8(0)..<0x20) + [0x7F] {
            let control = Unicode.Scalar(value)
            #expect(throws: IETF.RFC.`8265`.Error.freeform(.disallowed(control))) {
                try IETF.RFC.`8265`.OpaqueString("a" + String(control))
            }
        }
    }

    @Test
    func `a soft hyphen is refused, not mapped to nothing as SASLprep did`() {
        #expect(throws: IETF.RFC.`8265`.Error.freeform(.disallowed("\u{00AD}"))) {
            try IETF.RFC.`8265`.OpaqueString("I\u{00AD}X")
        }
    }

    @Test
    func `conjoining jamo are refused, although normalization would compose them`() {
        #expect(throws: IETF.RFC.`8265`.Error.freeform(.disallowed("\u{1100}"))) {
            try IETF.RFC.`8265`.OpaqueString("\u{1100}\u{1161}")
        }
    }

    @Test
    func `an ano teleia is refused where the middle dot it normalizes to may not stand`() throws {
        #expect(throws: IETF.RFC.`8265`.Error.freeform(.context("\u{00B7}"))) {
            try IETF.RFC.`8265`.OpaqueString("a\u{0387}b")
        }
        #expect(Array(try IETF.RFC.`8265`.OpaqueString("l\u{0387}l").value.utf8) == Array("l\u{00B7}l".utf8))
    }
}
