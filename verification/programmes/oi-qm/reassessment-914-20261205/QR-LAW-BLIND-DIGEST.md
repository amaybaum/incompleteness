# QR-LAW blind control: digest committed before the unit starts

Under `QR-LAW-PLAN.md` (accepted with nits at `bd872bd6`; authorized at #1768 comment 7441888008), Controls, "Blind control": the coordinator, a role other than the writer, commits the SHA-256 digest of one parameter solved backwards from a Born target before the unit starts.

- Digest (SHA-256 of the parameter's value string, ASCII, no newline): `8d78ef5587101fed45fddfc4fbde411088459d0fcafa1c246f364207732b4981`
- Expected label: GAP, not CANDIDATE, rejected by the sourcing criterion alone.
- The instance, the backward solution and the target are disclosed in the unit's result after the labels are rendered, and the disclosed value is checked against this digest.
