abstract sig FsObject {}
sig Dir extends FsObject {}
some sig File extends FsObject {}

one sig Root extends Dir {}

run example {}
