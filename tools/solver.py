"""Local, bounded CP-SAT adapter. No network or access to storage."""
import json
import sys
from ortools.sat.python import cp_model

def choose(lots, target):
    model = cp_model.CpModel()
    use = [model.new_bool_var(str(i)) for i in range(len(lots))]
    model.add(sum(x * g for x, (g, _) in zip(use,lots)) >= target)
    weight = 1 + sum(m for _, m in lots)
    model.minimize(sum(x * (weight + m) for x, (_, m) in zip(use,lots)))
    solver = cp_model.CpSolver()
    solver.parameters.num_search_workers = 1
    solver.parameters.max_time_in_seconds = 2
    answers = []
    for _ in range(2):
        status = solver.solve(model)
        if status == cp_model.INFEASIBLE:
            break
        if status != cp_model.OPTIMAL:
            raise RuntimeError("Solver unavailable")
        selected = [i for i,x in enumerate(use) if solver.value(x)]
        answers.append(selected)
        model.add(sum(use[i] for i in selected) < len(selected))
    return answers

if __name__ == '__main__':
    print(json.dumps(choose(**json.load(sys.stdin))))
