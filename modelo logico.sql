CREATE TABLE `autor`(
    `id_autor` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(255) NOT NULL,
    `fecha_nacimiento` DATE NOT NULL,
    `nacionalidad` VARCHAR(255) NOT NULL
);
CREATE TABLE `libros`(
    `id_libros` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(255) NOT NULL,
    `editorial` VARCHAR(255) NOT NULL,
    `categoria` VARCHAR(255) NOT NULL,
    `cantidad` INT NOT NULL,
    `precio` DECIMAL(8, 2) NOT NULL,
    `ISBN` INT NOT NULL,
    `fecha_creacion` DATE NOT NULL
);
CREATE TABLE `autor_libros`(
    `id_libros` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_autor` INT NOT NULL,
    PRIMARY KEY(`id_autor`)
);
CREATE TABLE `clientes`(
    `id_cliente` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(255) NOT NULL,
    `gmail` VARCHAR(255) NOT NULL,
    `numero_celular` INT NOT NULL,
    `direccion` VARCHAR(255) NOT NULL,
    `new_column` BIGINT NOT NULL
);
CREATE TABLE `pedidos`(
    `id_pedido` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `articulos_dentro` INT NOT NULL,
    `fecha_realizacion` DATE NOT NULL,
    `estado` BOOLEAN NOT NULL
);
CREATE TABLE `transacciones`(
    `id_transaccion` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `fecha_realizacion` DATE NOT NULL,
    `precio` DECIMAL(8, 2) NOT NULL,
    `metodo_pago` BOOLEAN NOT NULL
);
ALTER TABLE
    `clientes` ADD CONSTRAINT `clientes_id_cliente_foreign` FOREIGN KEY(`id_cliente`) REFERENCES `transacciones`(`id_transaccion`);
ALTER TABLE
    `autor` ADD CONSTRAINT `autor_id_autor_foreign` FOREIGN KEY(`id_autor`) REFERENCES `autor_libros`(`id_libros`);
ALTER TABLE
    `libros` ADD CONSTRAINT `libros_id_libros_foreign` FOREIGN KEY(`id_libros`) REFERENCES `autor_libros`(`id_autor`);
ALTER TABLE
    `clientes` ADD CONSTRAINT `clientes_id_cliente_foreign` FOREIGN KEY(`id_cliente`) REFERENCES `pedidos`(`id_pedido`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_id_pedido_foreign` FOREIGN KEY(`id_pedido`) REFERENCES `libros`(`id_libros`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_id_pedido_foreign` FOREIGN KEY(`id_pedido`) REFERENCES `transacciones`(`id_transaccion`);