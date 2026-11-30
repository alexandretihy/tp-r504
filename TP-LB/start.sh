

# (a) Réseau interne
docker network create tplb

# (b) Image du load-balancer
docker build -t im-nginx-lb ./tp-A

# (c) et (d) Dossiers et pages d'accueil
mkdir -p shared1 shared2
echo "<h1>Hello 1</h1>" > shared1/index.html
echo "<h1>Hello 2</h1>" > shared2/index.html

# (e) Serveurs web finaux
docker run -d --rm \
    --name nginx1 \
    -v "$(pwd)/shared1":/usr/share/nginx/html \
    -p 81:80 \
    --network tplb \
    nginx:latest

docker run -d --rm \
    --name nginx2 \
    -v "$(pwd)/shared2":/usr/share/nginx/html \
    -p 82:80 \
    --network tplb \
    nginx:latest

# (f) Load-balancer
docker run -d \
    --name nginx-lb \
    -p 83:80 \
    --network tplb \
    im-nginx-lb
