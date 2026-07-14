# Docker - Three Apps, One Container, Three Ports

A single Docker container that runs three different HTML applications on three different ports.

## Structure
```
Docker-Container/
├── app1/index.html    # App 1 - Todo App    (port 8080)
├── app2/index.html    # App 2 - Calculator  (port 8081)
├── app3/index.html    # App 3 - Stopwatch   (port 8082)
├── nginx.conf         # One server block per port
├── Dockerfile         # Common Dockerfile
└── README.md
```

## Build & Run

```bash
# 1. Build the image
docker build -t two-apps .

# 2. Run the container (map all three ports)
docker run -d --name two-apps -p 8080:8080 -p 8081:8081 -p 8082:8082 two-apps
```

## Open in browser
- App 1 (Todo):       http://localhost:8080
- App 2 (Calculator): http://localhost:8081
- App 3 (Stopwatch):  http://localhost:8082

## Update after a code change
Rebuild the image and restart the container:
```bash
docker build -t two-apps .
docker rm -f two-apps
docker run -d --name two-apps -p 8080:8080 -p 8081:8081 -p 8082:8082 two-apps
```

## Stop & Remove
```bash
docker stop two-apps && docker rm two-apps
```
