# workflow_snippets extracted from omoc-mvu-quality-gates.yml

-- around line 13 --
    types: \[opened, synchronize, reopened, ready\_for\_review\]  
  merge\_group:  
  workflow\_dispatch:  
    inputs:  
      force\_needs\_upgrade\_gate:  
        description: "Override needs\_upgrade\_gate (true|false). Highest priority."  
        required: false  
        default: ""  
      force\_target\_environment:  
        description: "Override target environment (omoc-default|omoc-advanced). Highest priority."  
        required: false  
        default: ""

permissions:  
  contents: read  
  actions: read  

-- around line 33 --
  cancel-in-progress: true

jobs:  
  router:  
    name: router  
    runs-on: ubuntu-latest  
    outputs:  
      needs\_upgrade\_gate: ${{ steps.decide.outputs.needs\_upgrade\_gate }}  
      target\_environment: ${{ steps.decide.outputs.target\_environment }}  
      dispatch\_profile: ${{ steps.decide.outputs.dispatch\_profile }}  
    steps:  
      \- uses: actions/checkout@v4

      \- id: decide  
        name: Decide dispatch profile / environment  
        shell: bash  

-- around line 132 --
            echo "needs\_upgrade\_gate=$needs\_upgrade\_gate"  
            echo "target\_environment=$target\_environment"  
            echo "dispatch\_profile=$dispatch\_profile"  
          } \>\> "$GITHUB\_OUTPUT"

          {  
            echo "\#\#\# Router Decision"  
            echo "- needs\_upgrade\_gate: \\\`$needs\_upgrade\_gate\\\`"  
            echo "- target\_environment: \\\`$target\_environment\\\`"  
            echo "- dispatch\_profile: \\\`$dispatch\_profile\\\`"  
            if \[\[ \-f ".omoc/router\_decision.json" \]\]; then  
              echo "- source: \\\`.omoc/router\_decision.json\\\`"  
            elif \[\[ "$EVENT\_NAME" \== "pull\_request" \]\] && echo "${PR\_LABELS\_JSON:-\[\]}" | grep \-qi '"name":"omoc-advanced"'; then  
              echo "- source: PR label \\\`omoc-advanced\\\`"  
            else  
              echo "- source: defaults/overrides"  

-- around line 181 --
  sys.exit(1)  
print("OK: omoc-advanced required\_reviewers configured and prevent\_self\_review=true.")  
PY

  quality\_gates:  
    name: quality-gates  
    needs: router  
    runs-on: ubuntu-latest  
    environment:  
      name: ${{ needs.router.outputs.target\_environment }}  
    steps:  
      \- uses: actions/checkout@v4

      \- name: Show selected dispatch / env  
        shell: bash  
        run: |  
