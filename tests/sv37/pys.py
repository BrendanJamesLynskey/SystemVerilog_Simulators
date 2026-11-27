# Usage: pys.py file.sv ...   Exit 1 and print each error when pyslang's elaboration reports one.
import sys, pyslang
tree = pyslang.syntax.SyntaxTree.fromFiles(sys.argv[1:])
comp = pyslang.ast.Compilation()
comp.addSyntaxTree(tree)
diags = comp.getAllDiagnostics()
eng = pyslang.DiagnosticEngine(comp.sourceManager)
errs = [d for d in diags if eng.getSeverity(d.code, d.location) in (pyslang.DiagnosticSeverity.Error, pyslang.DiagnosticSeverity.Fatal)]
for d in errs:
    print(f"{d.code}: {eng.formatMessage(d)}")
sys.exit(1 if errs else 0)
