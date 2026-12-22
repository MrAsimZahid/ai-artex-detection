import socket,sys,base64,time

def L(n):
    if n<128: return bytes([n])
    b=n.to_bytes((n.bit_length()+7)//8,'big'); return bytes([0x80|len(b)])+b
def T(tag,val): return bytes([tag])+L(len(val))+val
def I(n): return T(0x02, n.to_bytes(max(1,(n.bit_length()+7)//8),'big'))
def S(s): return T(0x04, s.encode())
def BOOL(v): return T(0x01, b'\xff' if v else b'\x00')
def E(n): return T(0x0a, n.to_bytes(1,'big'))

def parse_filter(f):
    f=f.strip()
    if f.startswith('(&'):
        parts=split_parts(f[2:-1]); return T(0xa0, b''.join(parse_filter(p) for p in parts))
    if f.startswith('(|'):
        parts=split_parts(f[2:-1]); return T(0xa1, b''.join(parse_filter(p) for p in parts))
    if f.startswith('(') and f.endswith(')'): return parse_filter(f[1:-1])
    if '=' in f:
        a,v=f.split('=',1)
        if v=='*': return T(0x87, a.encode())
        return T(0xa3, S(a)+S(v))
    raise ValueError(f)
def split_parts(s):
    out=[];d=0;cur=''
    for ch in s:
        cur+=ch
        if ch=='(': d+=1
        elif ch==')':
            d-=1
            if d==0: out.append(cur);cur=''
    return out

def ldap(host,port,base,filt,attrs,timeout=4):
    s=socket.socket(); s.settimeout(timeout); s.connect((host,port))
    s.sendall(T(0x30, I(1)+T(0x60, I(3)+S('')+T(0x80,b''))))
    time.sleep(0.3)
    try: b=s.recv(4096)
    except Exception: b=b''
    yield ('BIND', b)
    req=T(0x63, S(base)+E(0)+E(0)+E(0)+E(0)+BOOL(False)+parse_filter(filt)+T(0x30, b''.join(S(a) for a in attrs)))
    s.sendall(T(0x30, I(2)+req))
    buf=b''
    end=time.time()+timeout
    while time.time()<end:
        try:
            d=s.recv(65536)
            if not d: break
            buf+=d
            while True:
                if len(buf)<2: break
                # parse one message greedily
                try: msg,used=ber(buf,0)
                except Exception: used=0; msg=None
                if not used: break
                yield ('MSG', buf[:used]); buf=buf[used:]
        except socket.timeout: break
        except Exception: break
    s.close()

def ber(b,i):
    tag=b[i]; i+=1; n=b[i]; i+=1
    if n&0x80:
        k=n&0x7f; n=int.from_bytes(b[i:i+k],'big'); i+=k
    return b[i:i+n], i+n

def walk(node, depth=0):
    tag=node[0]; val=node[1:]
    if tag==0x30:
        i=0
        while i<len(val):
            ch,i=ber(val,i); yield from walk(ch,depth+1)
    else:
        yield tag,val

if __name__=='__main__':
    host=sys.argv[1]; base=sys.argv[2]; filt=sys.argv[3]; attrs=sys.argv[4].split(',') if len(sys.argv)>4 and sys.argv[4] else []
    for kind,data in ldap(host,389,base,filt,attrs):
        if kind=='BIND':
            print('BIND_RESP', base64.b64encode(data).decode()[:200])
            continue
        try:
            msg,_=ber(data,0)
        except Exception as e:
            print('PARSE_ERR',e); continue
        # msg = SEQ(id, op)
        i=0; mid,i=ber(msg,i); op,i=ber(msg,i); mtag=msg[i-len(op)-1]
        if mtag==0x64:
            j=0; dn,j=ber(op,j)
            print('ENTRY', dn.decode(errors='replace'))
            attrsseq=op[j:]
            j=0
            while j<len(attrsseq):
                a,j=ber(attrsseq,j); k=0
                while k<len(a):
                    at,k=ber(a,k); vals=a[k:]
                    print('ATTR', at.decode(errors='replace'), base64.b64encode(vals).decode())
                    break
                break
            # print each attr properly
            j=0
            while j<len(attrsseq):
                a,j=ber(attrsseq,j); k=0
                at,k=ber(a,k); jj=k
                while jj<len(a):
                    v,jj=ber(a,jj)
                    print('VAL', at.decode(errors='replace'), base64.b64encode(v).decode())
        elif mtag==0x65:
            j=0; rc,j=ber(op,j); md,j=ber(op,j); diag,j=ber(op,j)
            print('DONE', int.from_bytes(rc,'big'), diag.decode(errors='replace')[:120])
        elif mtag==0x73:
            print('REFERRAL', base64.b64encode(op).decode())
        else:
            print('OP', hex(mtag))
