import socket,sys,base64,time
def L(n):
    if n<128: return bytes([n])
    b=n.to_bytes((n.bit_length()+7)//8,'big'); return bytes([0x80|len(b)])+b
def T(tag,val): return bytes([tag])+L(len(val))+val
def I(n): return T(0x02,n.to_bytes(max(1,(n.bit_length()+7)//8),'big'))
def S(s): return T(0x04,s.encode())
def E(n): return T(0x0a,bytes([n]))
host=sys.argv[1]; port=int(sys.argv[2])
s=socket.socket(); s.settimeout(5); s.connect((host,port))
s.sendall(T(0x30,I(1)+T(0x60,I(3)+S('')+T(0x80,b''))))
time.sleep(0.5)
try: print('BINDRESP',base64.b64encode(s.recv(4096)).decode())
except Exception as e: print('BINDERR',e)
req=T(0x63,S('')+E(0)+E(0)+E(0)+E(0)+T(0x01,b'\x00')+T(0x87,b'objectClass')+T(0x30,b''))
s.sendall(T(0x30,I(2)+req)); print('SENT',len(req))
end=time.time()+6
while time.time()<end:
    try:
        d=s.recv(65536)
        if not d: print('CLOSED'); break
        print('CHUNK',len(d),base64.b64encode(d).decode())
    except socket.timeout: print('TIMEOUT'); break
    except Exception as e: print('ERR',e); break
s.close()
