import sys, json, numpy as np, soundfile as sf
from kokoro_onnx import Kokoro
model_dir, src, out_wav, out_js = sys.argv[1:5]
k = Kokoro(f"{model_dir}/kokoro-v1.0.onnx", f"{model_dir}/voices-v1.0.bin")
voice = k.get_voice_style("af_heart")*0.6 + k.get_voice_style("af_kore")*0.4
segs = json.load(open(src))
LEAD, GAP, TAIL = 0.35, 0.45, 1.6
sr = 24000; parts=[np.zeros(int(LEAD*sr),dtype=np.float32)]; t=LEAD; timing=[]
for s in segs:
    a, sr = k.create(s["text"], voice=voice, speed=1.0, lang="en-us")
    # trim leading/trailing near-silence so timings are tight
    idx=np.where(np.abs(a)>0.01)[0]; a=a[max(0,idx[0]-240):idx[-1]+480]
    d=len(a)/sr; timing.append({"id":s["id"],"start":round(t,3),"end":round(t+d,3),"caps":s["caps"]})
    parts += [a.astype(np.float32), np.zeros(int(GAP*sr),dtype=np.float32)]; t+=d+GAP
parts.append(np.zeros(int(TAIL*sr),dtype=np.float32)); t+=TAIL
sf.write(out_wav, np.concatenate(parts), sr)
open(out_js,"w").write("window.TIMING="+json.dumps(timing,indent=1)+";\nwindow.DURATION="+str(round(t,2))+";\n")
for x in timing: print(x["id"], x["start"], x["end"])
print("total", round(t,2))
