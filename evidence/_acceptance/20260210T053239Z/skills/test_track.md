TEST_TRACK for Skills Supply Chain Step2

1) pinact:
  - issue: pinact availability on GitHub-hosted runners may vary; if pinact action/cli not available, CI will fail as per Fail-Closed.
  - revoke_condition: Pinact upstream project archived or SHA-specific action removed.
  - reverify_command: python3 -m pip install pinact && pinact run --check

2) zizmor:
  - issue: zizmor is a Python package; runner must install via pip.
  - revoke_condition: zizmor ruleset deprecated.
  - reverify_command: python3 -m pip install zizmor==1.12.1 && zizmor .github/workflows

3) scorecard:
  - issue: ossf/scorecard-action pinned SHA may need update; GHAS required for certain features.
  - revoke_condition: ossf/scorecard-action removed from marketplace.
  - reverify_command: Use ossf/scorecard-action with pinned SHA, or run local scorecard CLI and produce SARIF.
