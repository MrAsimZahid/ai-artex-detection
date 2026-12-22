curl -sk -m 15 https://10.10.3.11:10250/pods | python3 -c "import sys,json; d=json.load(sys.stdin); [print(i['metadata']['namespace'], i['metadata']['name']) for i in d['items']]"
