"""Small lossless-atom S-expression reader/writer for native KiCad files."""
import json
import re

def parse(text):
    stack=[]
    result=None
    for token in re.findall(r'"(?:\\.|[^"\\])*"|[()]|[^\s()]+',text):
        if token=='(':
            node=[]
            if stack: stack[-1].append(node)
            stack.append(node)
        elif token==')': result=stack.pop()
        else: stack[-1].append(token)
    assert not stack
    return result

def dump(node,depth=0):
    if not isinstance(node,list): return node
    return '('+' '.join(dump(x,depth+1) for x in node)+')'

def value(token): return json.loads(token) if token.startswith('"') else token

def children(node,key): return [x for x in node if isinstance(x,list) and x[0]==key]
def child(node,key): return next((x for x in children(node,key)),None)
def property_value(node,key): return next((value(x[2]) for x in children(node,'property') if value(x[1])==key),None)
