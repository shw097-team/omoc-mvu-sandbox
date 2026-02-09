匯總: .github/workflows 下 workflows 摘要

- omoc-mvu-quality-gates.yml
  - on: pull_request, merge_group, workflow_dispatch
  - jobs: router (name: router), quality_gates (name: omoc-mvu / quality-gates)

- omoc-mvu-quality-gates-minimal.yml
  - on: pull_request, merge_group(types: [checks_requested])
  - jobs: quality_gates (name: omoc-mvu / quality-gates)

- omoc-mvu-quality-gates-trigger.yml
  - on: pull_request(types: [synchronize, opened, reopened]), merge_group
  - jobs: quality_gates (name: omoc-mvu / quality-gates)

- omoc-mvu-quality-gates-ssot.yml
  - on: pull_request(types: [opened, synchronize, reopened]), merge_group(types: [checks_requested]), workflow_dispatch
  - jobs: router (name: router), quality_gates (name: omoc-mvu / quality-gates)

- ci.yml
  - on: push(branches: [**]), pull_request, merge_group(branches: [main])
  - jobs: ssot-validation (name: Validate SSOT Structure), link-check (name: Check Documentation Links)

- omoc-sentinel.yml
  - on: push(branches: [main]), pull_request(branches: [main]), merge_group(types: [checks_requested])
  - jobs: audit (name: audit)
