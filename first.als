abstract sig FsObject {}

sig Dir extends FsObject {
  entries : set Entry
}

some sig File extends FsObject {}

one sig Root extends Dir {}


sig Entry {}
sig Name {}

run example {} 
