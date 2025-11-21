## BUILD / UPDATE DOCKER IMAGE

```bash
git clone https://github.com/dim0xff/qwen-code-docker.git
cd qwen-code-docker
bash ./build.sh
```

## RUN

```bash
docker run -it --rm --user $(id -u):$(id -g) -v "$(pwd)":/src -v "$HOME/.qwen":/home/node/.qwen -w /src qwen-code:latest
```
