USING: fry io.encodings.utf8 io.files kernel math math.parser
hash-sets math.combinatorics multiline peg.ebnf prettyprint sequences sets splitting strings ;
IN: day5

EBNF: button [=[
  digit    = [0-9]
  append   = "[" digit:d "]"
             => [[ d digit> '[ string>number 10 * _ + number>string ] ]]
  multiply = "[*" digit:d "]"
             => [[ d digit> '[ string>number _ * number>string ] ]]
  divide   = "[/" digit:d "]"
             => [[ d digit> '[ string>number _ /i number>string ] ]]
  replace  = "[" digit:a "->" digit:b "]"
             => [[ a 1string b 1string '[ _ _ replace ] ]]
  octal    = "[oct]"
             => [[ [ string>number >oct ] ]]
  bksp     = "[bksp]"
             => [[ [ dup length 1 = [ drop "0" ] [ but-last ] if ] ]]
  rule     = append | multiply | divide | replace | octal | bksp
]=]

"input.txt" utf8 file-contents [ CHAR: \n = ] trim-tail " " split
[ button ] map [ ] suffix 3 all-selections
[ "0" swap [ call( str -- str ) ] each ] map >hash-set
members [ string>number ] map sum .
