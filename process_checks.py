import json
import os

HEAD_SHA = "f75d17b22086d56449906fe7f4e0c8564d67904a"
WORKFLOW_RUNS_FILE = "workflow_runs.json"
CHECK_RUNS_FILE = "/home/codespace/.local/share/opencode/tool-output/tool_c3e6287d60014cXzqwNkIq6kvz"

def load_json(filepath):
    if not os.path.exists(filepath):
        return []
    try:
        with open(filepath, 'r') as f:
            return json.load(f)
    except json.JSONDecodeError:
        print(f"Error decoding JSON from {filepath}")
        return []

def main():
    workflow_runs = load_json(WORKFLOW_RUNS_FILE)
    
    check_runs_data = {}
    try:
        with open(CHECK_RUNS_FILE, 'r') as f:
            content = f.read()
            try:
                check_runs_data = json.loads(content)
            except:
                print("Warning: Could not fully parse check runs file, it might be truncated.")
    except Exception as e:
        print(f"Error reading check runs file: {e}")

    check_runs = check_runs_data.get("check_runs", []) if isinstance(check_runs_data, dict) else []

    relevant_workflow_runs = [
        run for run in workflow_runs 
        if run.get("headSha") == HEAD_SHA
    ]

    quality_gate_found = False
    for check in check_runs:
        if check.get("name") == "omoc-mvu / quality-gates":
            quality_gate_found = True
            break
            
    quality_gate_workflow_found = any(
        run.get("name") == ".github/workflows/omoc-mvu-quality-gates.yml" 
        for run in relevant_workflow_runs
    )
    
    gate_report = {
        "sha": HEAD_SHA,
        "quality_gate_found": quality_gate_found or quality_gate_workflow_found,
        "workflow_runs_count": len(relevant_workflow_runs),
        "check_runs_count": len(check_runs),
        "quality_gate_status": "found" if (quality_gate_found or quality_gate_workflow_found) else "missing"
    }
    
    matrix = {
        HEAD_SHA: {
            "workflow_runs": relevant_workflow_runs,
            "check_runs": check_runs
        }
    }

    with open("gate_report.json", "w") as f:
        json.dump(gate_report, f, indent=2)
        
    with open("checks_by_sha_matrix.json", "w") as f:
        json.dump(matrix, f, indent=2)

    if not relevant_workflow_runs and not check_runs:
        with open("hitl_trigger_card.md", "w") as f:
            f.write(f"# HITL Trigger: No CI Runs Found\n\n")
            f.write(f"No workflow runs or check runs were found for SHA `{HEAD_SHA}`.\n")
            f.write("Please investigate why CI has not triggered.\n")
    
    print("Processing complete.")

if __name__ == "__main__":
    main()
