CREATE TABLE medicos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    numero_licencia VARCHAR(50) UNIQUE NOT NULL
)
 
CREATE TABLE pacientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(20),
    documento_identidad VARCHAR(50) UNIQUE NOT NULL
)
 
CREATE TABLE citas (
    id SERIAL PRIMARY KEY,
    medico_id INT NOT NULL REFERENCES medicos(id),
    paciente_id INT NOT NULL REFERENCES pacientes(id),
    fecha TIMESTAMP NOT NULL,
    motivo TEXT,
    estado VARCHAR(20) NOT NULL CHECK (estado IN ('pendiente', 'completada', 'cancelada'))
)


-- Médicos
INSERT INTO medicos (nombre, especialidad, numero_licencia) VALUES
  ('Dra. Camila Ríos', 'Cardiología', 'LIC-001'),
  ('Dr. Andrés Mora', 'Pediatría', 'LIC-002'),
  ('Dra. Sofía Vargas', 'Dermatología', 'LIC-003'),
  ('Dr. Sin Citas', 'Medicina General', 'LIC-999'),
  ('Dr. carlos gonzalez', 'Cardiología', 'AB-003');

-- Pacientes
INSERT INTO pacientes (nombre, fecha_nacimiento, telefono, documento_identidad) VALUES
  ('Juan Pérez', '1985-03-12', '3001234567', 'CC-111'),
  ('Laura Gómez', '1992-07-25', '3109876543', 'CC-222'),
  ('Carlos Díaz', '1978-11-03', '3205551234', 'CC-333'),
  ('María Soto', '2001-01-18', '3006667788', 'CC-444'),
  ('Paciente de Prueba', '2000-01-01', '000000', 'CC-999');

-- Citas
INSERT INTO citas (medico_id, paciente_id, fecha, motivo, estado) VALUES
  (1, 1, '2025-08-01 09:00', 'Control tensión', 'pendiente'),
  (1, 2, '2025-08-01 10:00', 'Revisión anual', 'completada'),
  (2, 3, '2025-08-02 08:30', 'Fiebre recurrente', 'pendiente'),
  (2, 4, '2025-08-02 09:30', 'Vacunación', 'completada'),
  (3, 1, '2025-08-03 11:00', 'Dermatitis', 'cancelada'),
  (3, 3, '2025-08-04 14:00', 'Seguimiento', 'pendiente'),
  (4, 2, '2025-08-04 14:00', 'Seguimiento', 'pendiente');
  



select * from pacientes p ;
select * from citas ;
select * from medicos ;


-- esta sentencia busca a todos los pacientes y atraves del filtro where que consulta isnull, nos muestra exclusivamente a los que no tienen ninguna cita registrada
select p.nombre AS paciente_sin_cita, p.documento_identidad
from pacientes p
left join citas c on p.id = c.paciente_id
where c.id is null;

-- asegura que aparezcan todos los medicos y al filtrar por where con IS NULL, nos devuelve unicamente a los que no tienen citas asignadas
select m.especialidad, m.nombre as medico, c.id as id_cita
from citas c
right join medicos m on c.medico_id = m.id
where c.id is null;

-- organiza los registros de la tabla citas en su columna estado y renombramos una tabla como total y genera un resumen del total que lleva cada estado
select estado, count(*) as total
from citas
group by estado;

-- organiza los registros de la tabla medico en su columna especialidad y renombramos una tabla como numero_de_medicos y genera un resumen del total que lleva cada especialidad
select especialidad, count(*) as numero_de_medicos
from medicos
group by especialidad;

-- ordena los pacientes por su fecha de nacimiento de forma descendente y limita el resultado a solo dos primeros registros
select p.nombre , p.fecha_nacimiento 
from pacientes p 
order by p.fecha_nacimiento desc
limit 2;

-- ordena los medicos de forma alfabetico y realiza un salto con el offset de los dos primeros registrados y limita mostrando los dos siguientes
select m.nombre , m.especialidad 
from medicos m 
order by m.nombre asc
limit 2 offset 2;


