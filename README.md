# Node-RED personalizado con Alpine, cron-plus y cliente MySQL

Este proyecto esta pensado para que la imagen se construya en la nube usando GitHub Actions y se publique automaticamente en GitHub Container Registry. La base es la variante `minimal` oficial de Node-RED, que usa Alpine como sistema ligero.

La imagen instala:

- `node-red-contrib-cron-plus`
- cliente MySQL para Alpine mediante `mariadb-client`
- autenticacion por usuario y password activada por defecto

## Contenido

- `Dockerfile`: imagen personalizada
- `docker/settings.js`: configuracion de Node-RED
- `docker/entrypoint.sh`: genera el hash bcrypt en el arranque
- `.github/workflows/build.yml`: build multi-arquitectura con GitHub Actions

## Variables de entorno

Variables recomendadas:

- `NODE_RED_ENABLE_ADMIN_AUTH=true`
- `NODE_RED_USERNAME=admin`
- `NODE_RED_PASSWORD=tu-clave-segura`
- `NODE_RED_CREDENTIAL_SECRET=una-cadena-larga-y-aleatoria`
- `TZ=America/Bogota`

Si prefieres no pasar la clave en texto plano, puedes enviar directamente `NODE_RED_PASSWORD_HASH` y omitir `NODE_RED_PASSWORD`.

## Publicacion con GitHub Actions

1. Publica esta carpeta en un repositorio de GitHub.
2. Usa `main` como rama principal.
3. En GitHub, ve a `Settings > Actions > General` y confirma que el workflow tenga permisos de lectura y escritura sobre paquetes.
4. Haz push a `main`.

El workflow:

- compila para `linux/amd64` y `linux/arm64`
- publica la imagen en `ghcr.io/<tu-usuario>/nodered-custom`
- genera tags por rama, tag git, SHA y `latest` en la rama principal

## Uso de la imagen publicada

Cuando el workflow termine, puedes ejecutar la imagen publicada sin compilar localmente:

```bash
docker run -d \
  --name nodered-custom \
  -p 1880:1880 \
  -e TZ=America/Bogota \
  -e NODE_RED_ENABLE_ADMIN_AUTH=true \
  -e NODE_RED_USERNAME=admin \
  -e NODE_RED_PASSWORD='cambia-esta-clave' \
  -e NODE_RED_CREDENTIAL_SECRET='cambia-este-secreto' \
  -v node_red_data:/data \
  ghcr.io/<tu-usuario>/nodered-custom:latest
```

## Notas

- `httpNodeAuth` y `adminAuth` quedan activados con las mismas credenciales.
- El paquete de MySQL instalado es el cliente `mariadb-client`, que en Alpine es la opcion practica para conexiones y utilidades compatibles.
- Cambia la password y el `credential secret` antes de usar la imagen en ambientes reales.
