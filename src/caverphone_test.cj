package caverphone
import std.unittest.*
import std.unittest.testmacro.*
import std.unicode.*
import std.regex.*
import std.fs.*
import encoding.json.*
import serialization.serialization.*

@Test
public class caverphone_test {
    @TestCase
    func testHex(): Unit {
        let bytes = File.readFrom("D:\\code\\Cangjie\\caverphone\\src\\testdata.json")
        let a = String.fromUtf8(bytes)
        let json = JsonValue.fromStr(a)
        let arr = json.asArray()

        for (i in 0..arr.size()){
            var dm = DataModel.fromJson(arr[i])
            var A = Person.deserialize(dm)
            @Assert(caverphone(A.input), A.expected)
        }
    }
}

    