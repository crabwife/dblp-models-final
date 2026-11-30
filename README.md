undefined
The sensitivity runner reconstructs the primary dropout bins and rates
from the empirical panels and requires agreement with the saved primary
target. It records the matching cohort in `dropout_reference_audit.csv`
and `protocol.csv`. If neither panel reproduces the saved target, it stops
before simulations. After aggregation, `primary_equivalence_audit.csv`
checks all 55 shared empirical-start diagnostic means against the primary
ensemble. The deliberately different rank-slope window is excluded.
A failed equivalence audit stops the focused pipeline before plotting.
