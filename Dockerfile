# Imagen base
FROM ubuntu:22.04

# Autor / etiqueta
LABEL maintainer="Carlos Ocando"

# Evitar prompts interactivos
ENV DEBIAN_FRONTEND=noninteractive

# Instalar utilidades básicas
RUN apt-get update && apt-get install -y \
    vim \
    curl \
    git \
    tree \
    && apt-get clean

# Crear directorio de trabajo
RUN mkdir -p /data

# Declarar un volumen direccional
VOLUME ["/Users/carlosocando/Documentos/programacion/docker/mi_volumen:/data"]

# Directorio de trabajo
WORKDIR /data

# Comando por defecto
CMD ["/bin/bash"]