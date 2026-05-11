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
  ('Dra. Sofía Vargas', 'Dermatología', 'LIC-003');

-- Pacientes
INSERT INTO pacientes (nombre, fecha_nacimiento, telefono, documento_identidad) VALUES
  ('Juan Pérez', '1985-03-12', '3001234567', 'CC-111'),
  ('Laura Gómez', '1992-07-25', '3109876543', 'CC-222'),
  ('Carlos Díaz', '1978-11-03', '3205551234', 'CC-333'),
  ('María Soto', '2001-01-18', '3006667788', 'CC-444');

-- Citas
INSERT INTO citas (medico_id, paciente_id, fecha, motivo, estado) VALUES
  (1, 1, '2025-08-01 09:00', 'Control tensión', 'pendiente'),
  (1, 2, '2025-08-01 10:00', 'Revisión anual', 'completada'),
  (2, 3, '2025-08-02 08:30', 'Fiebre recurrente', 'pendiente'),
  (2, 4, '2025-08-02 09:30', 'Vacunación', 'completada'),
  (3, 1, '2025-08-03 11:00', 'Dermatitis', 'cancelada'),
  (3, 3, '2025-08-04 14:00', 'Seguimiento', 'pendiente');


-- Left join
SELECT m.nombre AS medico, c.fecha, c.motivo
FROM medicos m      
LEFT JOIN citas c ON m.id = c.medico_id;