import os
import ast
import networkx as nx

g = nx.DiGraph()

for root,_,files in os.walk("."):
    for f in files:
        if f.endswith(".py"):
            path=os.path.join(root,f)
            tree=ast.parse(open(path).read())

            for node in ast.walk(tree):
                if isinstance(node,ast.FunctionDef):
                    g.add_node(node.name)

print("Functions:",len(g.nodes()))
