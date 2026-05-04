# WorkLog


## Configurations

Rough notes for design decisions:
- how do I want to keep configurations?
- and where do I want to use them?

Generally, want to be sure I can comfortably run reproducible sweeps trivially
Easily test pieces of the code in isolation
Pass in overrides externally trivally too
I like simple, easy to reason about things


options

- use upstream systems
- against the spirit of this program, and too complicated

- make namedtuple classes, with nesting
- manually expand them
- simple, but tedious, need to wire up with argparse

- generate config definitions from function arguments
  - doesn't work very well for composition

- something like apple's approach where config goes to constructor arguments...?
- feels to complicated, can have strange side effects

- auto register configuration classes and expose them through arguments?
- something like how gflags does it ...
- leads to a soup of arguments, but it'll be consistent and well behaved?
- will need to ensure all classes are imported for arguments to work correctly
- and not super clear how to make more than one copy of the configurations

- other inspiration ?


---


generally only pass objects, not configurations around

worse is better start: no configs at all, just define the objects and pass things around
