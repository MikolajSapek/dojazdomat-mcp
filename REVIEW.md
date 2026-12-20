# Review rules

A failure here is a broken or inconsistent release: users install from main, so a bad manifest breaks every client at once. Also a leaked private detail in a public repo.

- Every finding cites file:line evidence. No evidence, no finding.
- Skip what check.sh already covers: JSON validity, version sync, name and length limits, em-dash and middle dot, tracked binaries.
- Flag any version bump missing from one manifest or from CHANGELOG.
- Flag a changed MCP URL, auth mode, tool name or tool description in manifests, README or the skill.
- Flag hostnames other than the public product URL, server names, local paths, keys, personal data.
- Flag changes to the OpenAI overlay test cases that name a tool the server does not have.
- At most 5 nits.
