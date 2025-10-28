# Introducción

### En este documento analizare el examen propuesto por el profesor en el skill de backend. Organizare el análisis por partes, las cuales son: {#en-este-documento-analizare-el-examen-propuesto-por-el-profesor-en-el-skill-de-backend.-organizare-el-análisis-por-partes-las-cuales-son}

### 1.Caso de estudio {#caso-de-estudio}

### 2.Modelo conceptual {#modelo-conceptual}

### 3.Modelo lógico {#modelo-lógico}

-entidades

-atributos

-cardinalidad

### 4.Formas normales {#formas-normales}

-1

-2

-3

# Caso de estudio {#caso-de-estudio-1}

## El examen que analizare se basa en una base de datos centrada a la compra y venta de libros. Esto incluye sus clientes, autores, transacciones, etc. Todo este análisis se hará con el fin de crear una base de datos robusta, lógica y fácil de modificar en un futuro. {#el-examen-que-analizare-se-basa-en-una-base-de-datos-centrada-a-la-compra-y-venta-de-libros.-esto-incluye-sus-clientes-autores-transacciones-etc.-todo-este-análisis-se-hará-con-el-fin-de-crear-una-base-de-datos-robusta-lógica-y-fácil-de-modificar-en-un-futuro.}

# Modelo Conceptual {#modelo-conceptual-1}

Al empezar el modelo conceptual primero hice el análisis en cuaderno
para después digitalizarlo. De esta manera resulta mas eficiente el
proceso y facilita encontrar y resolver errores a medida que el modelo
conceptual se realiza. Después digitalice el modelo conceptual y me di
cuenta de una relación extra que faltaba así que la añadí. A
continuación mostrare las entidades, sus atributos y su cardenalidad

entidades:

-libros: id libros (llave primaria), nombre, editorial, categoría,
cantidad, precio, ISBN, fecha de creación.

-autor: id autor (llave primaria), nombre, fecha de nacimiento,
nacionalidad.

-clientes: id clientes (llave primaria), dirección, numero celular,
email, nombre.

-pedidos: id pedidos, id clientes (llave foránea),id libros (llave
foránea), cantidad, fecha de pedido.

-transacciones: id transacciones, id clientes (llave foránea), id
pedidos (llave foránea), fecha transacción, precio total, método de
pago.

cardenalidad:

libros\>-\<autor

pedidos-\|-\<libros

pedidos-\|-\|-transacciones

pedidos\>-\|-clientes

transacciones-\|-\|-clientes

# Modelo lógico {#modelo-lógico-1}

Para hacer el modelo lógico me base en el modelo conceptual para hacer
todas las relaciones con la única excepción de que cree una tabla
intermedia, o tabla puente, para hacer una conexión de muchos a muchos
entre la entidad autor y la entidad libros. Sin la tabla intermedia este
proceso no hubiera sido posible en el modelo lógico
