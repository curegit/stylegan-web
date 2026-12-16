# StyleGAN Web Containers

This project provides sample configurations for deploying StyleGAN models and web-based user interface using Docker, integrated with FastAPI for the backend and Vue.js for the frontend.

This repository consists of the following two submodules:

- [StyleGAN FastAPI](https://github.com/curegit/stylegan-fastapi)
- [StyleGAN Vue](https://github.com/curegit/stylegan-vue)

## Compose Up Locally

```sh
git clone --recursive https://github.com/curegit/stylegan-web.git
cd stylegan-web
docker compose build
docker compose up
```

## Pull from GHCR

```sh
# API Server
docker run -d -p 8000:8000 --pull always "ghcr.io/curegit/stylegan-web-server:latest"
# Client
docker run -d -p 5173:5173 --env VITE_STYLEGAN_API="http://localhost:8000" --pull always "ghcr.io/curegit/stylegan-web-client:latest"
```

## License

This project is licensed under the [CC BY-NC 4.0](LICENSE).

Please refer to the licenses of the submodules as well.
