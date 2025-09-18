abstract sig FsObject {}
sig Dir extends FsObject {}
some sig File extends FsObject {}

one sig Root extends Dir {}


sig Entry {}
sig Name {}

run example {} for 5 but 2 Entry, exactly 3 Name
