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