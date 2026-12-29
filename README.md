# Metrolist para KebianOS

Este repositorio empaqueta Metrolist como un paquete Debian `amd64`. El proyecto original se publica en [metrolist.cc](https://metrolist.cc/); este repositorio contiene el empaquetado de KebianOS, no el código fuente de la aplicación.

## Cómo funciona el paquete

El `.deb` instala un AppImage preconstruido de Metrolist junto con el lanzador de escritorio, el icono y la licencia. Las reglas Debian omiten las etapas de compilación y pruebas: empaquetar el AppImage **no equivale a compilar ni probar la aplicación desde su código fuente**. El paquete declara como dependencia `libwebkit2gtk-4.1-0` y solo se publica para `amd64`.

Antes de actualizar el AppImage, verifica que provenga de una publicación oficial, conserva la licencia correspondiente y registra su versión y checksum para que el origen del binario sea trazable.

## Crear el paquete

En Debian, instala `build-essential`, `devscripts` y `debhelper`, además de las dependencias necesarias para el empaquetado. Desde la raíz del repositorio:

```sh
make
```

El objetivo empaqueta el AppImage presente en el repositorio y coloca el `.deb` en `deb/`. `make clean` borra los artefactos de empaquetado; `make purge` también elimina el directorio de trabajo `build/`.

## Licencia y soporte

Consulta el archivo `LICENSE` incluido en este repositorio y la información del proyecto original para los términos de redistribución. Los problemas específicos del empaquetado de KebianOS deben reportarse aquí; los errores de la aplicación deben dirigirse también al proyecto upstream.
