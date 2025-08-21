select
concat(estudiantes.nombre," ", estudiantes.apellido) as estudiante,
grados.nombre as grado,
libros.titulo,
concat(autores.nombre, " ", autores.apellido) as autor
from
grados inner join estudiantes
on grados.codigo_grado = estudiantes.codigo_grado
inner join prestamos
on estudiantes.carne_alumno = prestamos.carne_alumno
inner join libros
on libros.codigo_libro = prestamos.codigo_libro
inner join autores
on autores.codigo_autor = libros.codigo_autor;

/*mostrar nombre de todos los libros prestados pero solo una vez*/

select distinct
libros.titulo
from
libros inner join prestamos
on libros.codigo_libro = prestamos.codigo_libro;

select
prestamos.fecha_prestamo
from prestamos;

insert into libros values(10001,4,200,"Libro Inventadito",200,"bolsillo",100,2,2025);

insert into prestamos values(3586,10001,2013034,"2025/08/19","2025/08/23",1008);

/*mostrar nombre de los libros no prestados*/

select
libros.titulo,
prestamos.fecha_prestamo
from
prestamos right join libros
on libros.codigo_libro = prestamos.codigo_libro
where
prestamos.fecha_prestamo is null;


/*ejemplo 1*/

select
libros.codigo_libro,
libros.titulo,
libros.precio,
format((libros.precio*12/100),2) as iva,
format((precio + (libros.precio*12/100)),2) as precio_total,
concat (autores.nombre," ",autores.apellido) as autor
from
libros inner join autores
on autores.codigo_autor = libros.codigo_autor;

/*ejemplo 2*/
select
libros.codigo_libro,
libros.titulo,
libros.precio,
format((libros.precio*12/100),2) as iva,
format((precio + (libros.precio*12/100)),2) as precio_total,
concat (autores.nombre," ",autores.apellido) as autor,
editoriales.nombre as editorial
from
libros inner join autores
on autores.codigo_autor = libros.codigo_autor
inner join editoriales
on editoriales.codigo_editorial = libros.codigo_editorial;

/*ejemplo 3*/

select
libros.codigo_libro,
libros.titulo,
libros.numero_paginas,
libros.precio,
editoriales.nombre
from
libros inner join editoriales
on editoriales.codigo_editorial = libros.codigo_editorial
where
editoriales.nombre="Editorial 100"
order by libros.precio,
libros.titulo;


/*activida 1*/
select
libros.codigo_libro,
libros.titulo,
libros.numero_paginas,
libros.precio,
format((libros.precio*12/100),2) as iva,
format((precio + (libros.precio*12/100)),2) as precio_neto
from
libros inner join editoriales
on editoriales.codigo_editorial = libros.codigo_editorial
where
editoriales.nombre="editorial 300"
order by libros.titulo;

/*activida 2*/
select
libros.codigo_libro,
libros.titulo,
libros.numero_paginas,
editoriales.nombre,
concat (autores.nombre," ",autores.apellido) as autor
from
libros inner join autores
on libros.codigo_autor = autores.codigo_autor
inner join editoriales
on libros.codigo_editorial = editoriales.codigo_editorial
order by editoriales.nombre,
autores.nombre;

/*activida 3*/
select
libros.codigo_libro,
libros.titulo,
libros.numero_paginas,
libros.precio,
editoriales.nombre,
autores.nombre
from
libros inner join autores
on libros.codigo_autor = autores.codigo_autor
inner join editoriales
on libros.codigo_editorial = editoriales.codigo_editorial
where autores.nombre="laura";

/*activida 4*/
select
libros.codigo_libro,
libros.titulo,
concat (autores.nombre," ",autores.apellido) as autorcillo,
autores.nacionalidad,
libros.precio
from
libros inner join autores
on libros.codigo_autor = autores.codigo_autor
where libros.precio > 750;

/*activida 5*/
select
libros.codigo_libro,
libros.titulo,
libros.numero_paginas,
prestamos.fecha_prestamo
from
libros inner join prestamos
on libros.codigo_libro = prestamos.codigo_libro
where prestamos.fecha_prestamo= "2019-11-13";

/*activida 6*/
select
estudiantes.carne_alumno,
concat(estudiantes.nombre," ",estudiantes.apellido) as nombrecillo,
estudiantes.direccion,
estudiantes.telefono,
estudiantes.fechanacimiento,
grados.nombre
from
estudiantes inner join grados
on estudiantes.codigo_grado = grados.codigo_grado
where grados.nombre ="segundo primaria"
order by estudiantes.fechanacimiento;

/*activida 7*/
select
prestamos.codigo_libro,
libros.titulo,
concat(autores.nombre," ",autores.apellido) as autorcillo,
prestamos.fecha_prestamo,
prestamos.fecha_devolucion,
prestamos.carne_alumno
from
prestamos inner join libros
on prestamos.codigo_libro = libros.codigo_libro
inner join autores
on libros.codigo_autor = autores.codigo_autor
where prestamos.carne_alumno = 2013006;

/*activida 8*/
select
prestamos.carne_alumno,
concat(estudiantes.nombre," ",estudiantes.apellido) as nombrecillo,
estudiantes.telefono,
libros.titulo
from
prestamos inner join estudiantes
on prestamos.carne_alumno = estudiantes.carne_alumno
inner join libros
on prestamos.codigo_libro = libros.codigo_libro
where libros.titulo = "Libro 7";

/*activida 9*/
select
libros.codigo_libro,
libros.titulo,
libros.precio,
estados.nombre
from
libros inner join estados
on libros.estado = estados.codigo_estado;

/*activida 10*/
select
libros.codigo_libro,
libros.titulo,
concat(autores.nombre," ",autores.apellido) as autorcillo,
editoriales.codigo_editorial
from
libros inner join autores
on libros.codigo_autor = autores.codigo_autor
inner join editoriales
on libros.codigo_editorial = editoriales.codigo_editorial
where editoriales.codigo_editorial = 700;

/*activida 11*/

select
prestamos.codigo_libro,
libros.titulo,
libros.edicion,
empleados.codigo_empleado
from
prestamos inner join libros
on prestamos.codigo_libro = libros.codigo_libro
inner join empleados
on prestamos.codigo_empleado = empleados.codigo_empleado
where empleados.codigo_empleado = 1007;
