import os
import faiss
import pickle
from sentence_transformers import SentenceTransformer

model = SentenceTransformer("all-MiniLM-L6-v2")

files = []
texts = []

for root, _, fs in os.walk("."):
    for f in fs:
        if f.endswith((".py",".js",".ts",".go",".java",".cpp")):
            path = os.path.join(root,f)
            try:
                txt=open(path).read()
                files.append(path)
                texts.append(txt)
            except:
                pass

emb = model.encode(texts)

index = faiss.IndexFlatL2(len(emb[0]))
index.add(emb)

pickle.dump((files,index),open(".ai-index","wb"))

print("Indexed",len(files),"files")
