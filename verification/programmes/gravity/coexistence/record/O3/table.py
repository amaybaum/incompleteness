# scan_40.bin: the 24 yes/no columns of the wide scan, bit-packed; positions in the order of scan_wide.py; the two columns of mark counts are left out (zero)
import lzma,numpy as np
def scan40():
    d=np.frombuffer(lzma.decompress(open('scan_40.bin','rb').read()),np.uint8);p=lzma.decompress(open('scan_40.pos','rb').read())
    g=np.frombuffer(p,np.int8).reshape(4,-1).T;n=len(g);b=np.unpackbits(d.reshape(24,-1),axis=1)[:,:n].T
    r=np.zeros((n,30),int);r[:,:4]=g;r[:,4:16]=b[:,:12];r[:,17:29]=b[:,12:];return r
