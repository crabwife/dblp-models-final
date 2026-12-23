% One citation per footer column, in order of appearance.
ENTRY { author title journal volume pages year eprint doi } {} {}
INTEGERS { number }
STRINGS { venue link }
FUNCTION {reference}
{ number #1 + 'number :=
  journal empty$ { "" } { journal } if$ 'venue :=
  doi 'link :=
  % The shared record still cites the preprint. Use the journal DOI on the poster.
  doi "10.48550/arXiv.2309.04414" =
    { "npj Complexity" 'venue :=
      "10.1038/s44260-026-00091-1" 'link := }
    'skip$
  if$
  "\posterreference{" write$ number int.to.str$ write$ "}{" write$ cite$ write$ "}" write$ newline$
  "  {" write$ author #1 "{f.~}{vv~}{ll}" format.name$ write$
  author num.names$ #1 > { " et~al." write$ } 'skip$ if$
  "}{" write$ year write$ "}{" write$ title write$ "}" write$ newline$
  "  {" write$
  venue empty$
    { "arXiv:" write$ eprint write$ }
    { "\emph{" write$ venue write$ "}" write$
      volume empty$ 'skip$ { " \textbf{" write$ volume write$ "}" write$ } if$
      pages empty$ 'skip$ { ", " write$ pages write$ } if$
    }
  if$
  "}{" write$ link write$ "}" write$ newline$
}
FUNCTION {article} { reference }
FUNCTION {misc} { reference }
READ
ITERATE {call.type$}
