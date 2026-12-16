# Ampliación de la tienda online

## Integrantes
- Alejandro Lagos Arranz
- Darek Ariel Valdiviezo
- Alejandro Cebrián Cid

## Descripción
Ampliación de una base de datos de una tienda online mediante
la incorporación de categorías de productos y reseñas.

## Herramientas
- MySQL / MariaDB
- HTML
- CSS
- JavaScript
- Mermaid
- GitHub
- Visual Studio Code

## Diseño entidad-relación

```mermaid
erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--o{ LINEAS_PEDIDO : contiene
    PRODUCTOS ||--o{ LINEAS_PEDIDO : incluye
    CATEGORIAS ||--o{ PRODUCTOS : clasifica
    CLIENTES ||--o{ RESENAS : escribe
    PRODUCTOS ||--o{ RESENAS : recibe

    CLIENTES {
        INT id_cliente PK
        VARCHAR nombre
        VARCHAR apellidos
        VARCHAR email
    }

    CATEGORIAS {
        INT id_categoria PK
        VARCHAR nombre UK
        VARCHAR descripcion
    }

    PRODUCTOS {
        INT id_producto PK
        INT id_categoria FK
        VARCHAR nombre
        DECIMAL precio
        INT stock
    }

    PEDIDOS {
        INT id_pedido PK
        INT id_cliente FK
        DATETIME fecha_pedido
        VARCHAR estado
        DECIMAL total
    }

    LINEAS_PEDIDO {
        INT id_linea PK
        INT id_pedido FK
        INT id_producto FK
        INT cantidad
        DECIMAL precio_unitario
    }

    RESENAS {
        INT id_resena PK
        INT id_cliente FK
        INT id_producto FK
        INT puntuacion
        TEXT comentario
        DATETIME fecha_publicacion
    }
```

## Alternativas de diseño

### Categorías
- Alternativa 1: guardar la categoría como texto en PRODUCTOS.
- Alternativa 2: crear una tabla CATEGORIAS.

Elegimos la segunda porque evita duplicidades y facilita
el mantenimiento.

### Reseñas
- Alternativa 1: utilizar UNIQUE.
- Alternativa 2: utilizar un TRIGGER.

Elegimos UNIQUE porque es más sencillo y garantiza
la integridad de los datos.

### Reseñas anónimas
- Alternativa 1: permitir reseñas anónimas.
- Alternativa 2: exigir clientes registrados.

Elegimos la segunda para identificar al autor.

### Borrado de categorías
- Alternativa 1: ON DELETE RESTRICT.
- Alternativa 2: ON DELETE SET NULL.

Elegimos RESTRICT para impedir eliminar categorías
con productos asociados.

### Borrado de reseñas
- Alternativa 1: ON DELETE CASCADE.
- Alternativa 2: ON DELETE RESTRICT.

Elegimos CASCADE para eliminar las reseñas automáticamente
cuando se elimina un producto.

## Prototipos

Se incluyen tres pantallas en la carpeta app:

- Listado de productos.
- Listado de clientes.
- Listado de pedidos con sus líneas de pedido.

## Script SQL

El script de creación y los datos de ejemplo se encuentran en:

`db/init/01_init.sql`