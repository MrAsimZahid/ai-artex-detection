import socket,sys,base64,time,ssl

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
        return T(0xa0, b''.join(parse_filter(p) for p in split_parts(f[2:-1])))
    if f.startswith('(|'):
        return T(0xa1, b''.join(parse_filter(p) for p in split_parts(f[2:-1])))
    if f.startswith('(') and f.endswith(')'): return parse_filter(f[1:-1])
    a,v=f.split('=',1)
    if v=='*': return T(0x87, a.encode())
    return T(0xa3, S(a)+S(v))
def split_parts(s):
    out=[];d=0;cur=''
    for ch in s:
        cur+=ch
        if ch=='(': d+=1
        elif ch==')':
            d-=1
            if d==0: out.append(cur);cur=''
    return out

def ber(b,i):
    tag=b[i]; i+=1; n=b[i]; i+=1
    if n&0x80:
        k=n&0x7f; n=int.from_bytes(b[i:i+k],'big'); i+=k
    return tag, b[i:i+n], i+n

def ldap(host,port,base,filt,attrs,scope=0,size=2000,timeout=6,user='',pw=''):
    s=socket.socket(); s.settimeout(timeout); s.connect((host,port))
    if port in (636,3269):
        s=ssl._create_unverified_context().wrap_socket(s, server_hostname=host)
    s.sendall(T(0x30, I(1)+T(0x60, I(3)+S(user)+T(0x80,pw.encode()))))
    time.sleep(0.3)
    try: b=s.recv(4096)
    except Exception: b=b''
    yield ('BIND', b)
    req=T(0x63, S(base)+E(scope)+E(0)+I(size)+I(10)+BOOL(False)+parse_filter(filt)+T(0x30, b''.join(S(a) for a in attrs)))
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
                try: t,val,used=ber(buf,0)
                except Exception: used=0
                if not used: break
                yield ('MSG', buf[:used]); buf=buf[used:]
        except socket.timeout: break
        except Exception: break
    s.close()

if __name__=='__main__':
    hp=sys.argv[1].split(':'); host=hp[0]; port=int(hp[1]) if len(hp)>1 else 389; base=sys.argv[2]; filt=sys.argv[3]; attrs=sys.argv[4].split(',') if len(sys.argv)>4 and sys.argv[4] else []
    scope=int(sys.argv[5]) if len(sys.argv)>5 else 0
    user=sys.argv[6] if len(sys.argv)>6 else ''
    pw=sys.argv[7] if len(sys.argv)>7 else ''
    for kind,data in ldap(host,port,base,filt,attrs,scope,user=user,pw=pw):
        if kind=='BIND':
            print('BIND_RESP', base64.b64encode(data).decode()[:200]); continue
        try: t,msg,_=ber(data,0)
        except Exception as e:
            print('PARSE_ERR',e); continue
        try:
            t1,mid,i=ber(msg,0); t2,op,i=ber(msg,i)
        except Exception as e:
            print('HDR_ERR',e); continue
        if t2==0x64:
            j=0; tdn,dn,j=ber(op,0)
            print('ENTRY', dn.decode(errors='replace'))
            try: tseq,seq,j=ber(op,j)
            except Exception: continue
            k=0
            while k < len(seq):
                try: ta,a,k=ber(seq,k)
                except Exception: break
                m=0
                try: tat,at,m=ber(a,0)
                except Exception: continue
                while m < len(a):
                    try: tv,v,m=ber(a,m)
                    except Exception: break
                    print('VAL', at.decode(errors='replace'), base64.b64encode(v).decode())
        elif t2==0x65:
            j=0; trc,rc,j=ber(op,0); tmd,md,j=ber(op,j); tdg,diag,j=ber(op,j)
            print('DONE', int.from_bytes(rc,'big'), diag.decode(errors='replace')[:120])
        elif t2==0x73:
            print('REFERRAL', base64.b64encode(op).decode())
        else:
            print('OP', hex(t2))
