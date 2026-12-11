USING: deques dlists fry hash-sets io.encodings.utf8 io.files kernel
locals math math.parser multiline peg.ebnf prettyprint sequences sets
splitting strings ;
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

:: recursive-dp ( set list quots -- set )
    list pop-front :> x
    x set adjoin
    quots [ x swap call( str -- str ) ] map
    [ length 5 < ] filter
    [ set in? not ] filter
    [ list push-back ] each
    list deque-empty?
    [ set ]
    [ set list quots recursive-dp ] if ;

:: create-recursive-dp ( filename -- quot )
    filename utf8 file-contents [ CHAR: \n = ] trim-tail " " split
    [ button ] map :> quots
    [ quots recursive-dp ] ;

HS{ } clone { "0" } >dlist
"input.txt" create-recursive-dp call( set list -- set )
members [ string>number ] map sum .
