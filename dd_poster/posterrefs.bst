% One citation per footer column, in order of appearance.
ENTRY { author title journal volume pages year eprint doi } {} {}
INTEGERS { number }
FUNCTION {reference}
{ number #1 + 'number :=
  "\posterreference{" write$ number int.to.str$ write$ "}{" write$ cite$ write$ "}" write$ newline$
  "  {" write$ author #1 "{f.~}{vv~}{ll}" format.name$ write$
  author num.names$ #1 > { " et~al." write$ } 'skip$ if$
  "}{" write$ year write$ "}{" write$ title write$ "}" write$ newline$
  "  {" write$
  journal empty$
    { "arXiv:" write$ eprint write$ }
    { "\emph{" write$ journal write$ "} \textbf{" write$ volume write$ "}, " write$ pages write$ }
  if$
  "}{" write$ doi write$ "}" write$ newline$
}
FUNCTION {article} { reference }
FUNCTION {misc} { reference }
READ
ITERATE {call.type$}
