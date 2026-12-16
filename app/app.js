
const productos = [
    {nombre:"Teclado RGB", categoria:"Periféricos", precio:79.99, stock:25},
    {nombre:"Ratón inalámbrico", categoria:"Periféricos", precio:29.99, stock:40},
    {nombre:"Monitor 27 pulgadas", categoria:"Monitores", precio:189.99, stock:15},
    {nombre:"SSD 1TB", categoria:"Almacenamiento", precio:99.99, stock:30}
];

const clientes = [
    {nombre:"Carlos", apellidos:"García López", email:"carlos@gmail.com"},
    {nombre:"Laura", apellidos:"Martínez Pérez", email:"laura@gmail.com"},
    {nombre:"Ana", apellidos:"Sánchez Ruiz", email:"ana@gmail.com"}
];

const pedidos = [
    {
        id:1,
        cliente:"Carlos García López",
        productos:[
            {nombre:"Teclado RGB", cantidad:1, precio:79.99},
            {nombre:"Ratón inalámbrico", cantidad:1, precio:29.99}
        ]
    },
    {
        id:2,
        cliente:"Laura Martínez Pérez",
        productos:[
            {nombre:"Monitor 27 pulgadas", cantidad:1, precio:189.99}
        ]
    }
];

const pagina = location.pathname.split("/").pop();

if (pagina === "productos.html") {
    const tabla = document.getElementById("tabla-productos");

    function mostrar(datos) {
        tabla.innerHTML = datos.map(p => `
            <tr>
                <td>${p.nombre}</td>
                <td>${p.categoria}</td>
                <td>${p.precio.toFixed(2)} €</td>
                <td>${p.stock}</td>
            </tr>
        `).join("");
    }

    mostrar(productos);

    document.getElementById("buscar").addEventListener("input", e => {
        mostrar(productos.filter(p =>
            p.nombre.toLowerCase().includes(e.target.value.toLowerCase())
        ));
    });
}

if (pagina === "clientes.html") {
    const tabla = document.getElementById("tabla-clientes");

    function mostrar(datos) {
        tabla.innerHTML = datos.map(c => `
            <tr>
                <td>${c.nombre}</td>
                <td>${c.apellidos}</td>
                <td>${c.email}</td>
            </tr>
        `).join("");
    }

    mostrar(clientes);

    document.getElementById("buscar").addEventListener("input", e => {
        mostrar(clientes.filter(c =>
            (c.nombre + " " + c.apellidos + " " + c.email)
            .toLowerCase().includes(e.target.value.toLowerCase())
        ));
    });
}

if (pagina === "pedidos.html") {
    const contenedor = document.getElementById("tabla-pedidos");

    contenedor.innerHTML = pedidos.map(p => {
        const total = p.productos.reduce(
            (suma, l) => suma + l.cantidad * l.precio, 0
        );

        return `
            <div class="pedido">
                <h2>Pedido #${p.id}</h2>
                <p>Cliente: ${p.cliente}</p>

                <table>
                    <tr>
                        <th>Producto</th>
                        <th>Cantidad</th>
                        <th>Precio</th>
                        <th>Subtotal</th>
                    </tr>

                    ${p.productos.map(l => `
                        <tr>
                            <td>${l.nombre}</td>
                            <td>${l.cantidad}</td>
                            <td>${l.precio.toFixed(2)} €</td>
                            <td>${(l.cantidad * l.precio).toFixed(2)} €</td>
                        </tr>
                    `).join("")}
                </table>

                <h3>Total: ${total.toFixed(2)} €</h3>
            </div>
        `;
    }).join("");
}
