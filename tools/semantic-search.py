import pickle
import sys
from sentence_transformers import SentenceTransformer

model = SentenceTransformer("all-MiniLM-L6-v2")

query=sys.argv[1]

files,index=pickle.load(open(".ai-index","rb"))

q=model.encode([query])

D,I=index.search(q,5)

for i in I[0]:
    print(files[i])
