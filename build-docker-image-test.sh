PROJECT_NAME=sd-socle-europe-test
DOCKER_TAG="latest"

git clone --branch dev --recurse-submodules https://gitlab.ign.fr/rdi/archivage/commons/socle.git

DOCKER_BUILDKIT=1 docker build \
    --no-cache \
    -t $PROJECT_NAME:$DOCKER_TAG \
    -f Dockerfile.test .
