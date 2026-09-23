-- DROP SCHEMA ry;

CREATE SCHEMA ry AUTHORIZATION postgres;

-- DROP SEQUENCE ry.clients_id_clients_seq;

CREATE SEQUENCE ry.clients_id_clients_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.consultations_id_consultation_seq;

CREATE SEQUENCE ry.consultations_id_consultation_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.document_types_id_document_type_seq;

CREATE SEQUENCE ry.document_types_id_document_type_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.employees_id_employees_seq;

CREATE SEQUENCE ry.employees_id_employees_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.medical_appointments_id_medical_appoiments_seq;

CREATE SEQUENCE ry.medical_appointments_id_medical_appoiments_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.medical_records_consultations_id_seq;

CREATE SEQUENCE ry.medical_records_consultations_id_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.medical_records_id_medical_records_seq;

CREATE SEQUENCE ry.medical_records_id_medical_records_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.pet_services_id_pet_service_seq;

CREATE SEQUENCE ry.pet_services_id_pet_service_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.pets_id_pets_seq;

CREATE SEQUENCE ry.pets_id_pets_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.profiles_id_profile_seq;

CREATE SEQUENCE ry.profiles_id_profile_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.roles_id_roles_seq;

CREATE SEQUENCE ry.roles_id_roles_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.services_appoiments_id_services_appoiment_seq;

CREATE SEQUENCE ry.services_appoiments_id_services_appoiment_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.services_id_service_seq;

CREATE SEQUENCE ry.services_id_service_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.treatments_id_treatments_seq;

CREATE SEQUENCE ry.treatments_id_treatments_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.users_id_users_seq;

CREATE SEQUENCE ry.users_id_users_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;
-- DROP SEQUENCE ry.veterinarians_id_vets_seq;

CREATE SEQUENCE ry.veterinarians_id_vets_seq
	INCREMENT BY 1
	MINVALUE 1
	MAXVALUE 2147483647
	START 1
	CACHE 1
	NO CYCLE;-- ry.clients definition

-- Drop table

-- DROP TABLE ry.clients;

CREATE TABLE ry.clients (
	id_clients serial4 NOT NULL, -- Identificador único del cliente
	profiles_id int4 NOT NULL, -- Referencia al perfil del cliente
	registration_date date NOT NULL, -- Fecha de registro del cliente
	status varchar(20) NOT NULL, -- Estado del cliente (activo/inactivo)
	CONSTRAINT clients_id_clients_not_null NOT NULL id_clients,
	CONSTRAINT clients_pkey PRIMARY KEY (id_clients),
	CONSTRAINT clients_profiles_id_not_null NOT NULL profiles_id,
	CONSTRAINT clients_registration_date_not_null NOT NULL registration_date,
	CONSTRAINT clients_status_not_null NOT NULL status,
	CONSTRAINT uk_clients_profile_id UNIQUE (profiles_id)
);
COMMENT ON TABLE ry.clients IS 'Clientes (dueños de mascotas) registrados en la veterinaria';

-- Column comments

COMMENT ON COLUMN ry.clients.id_clients IS 'Identificador único del cliente';
COMMENT ON COLUMN ry.clients.profiles_id IS 'Referencia al perfil del cliente';
COMMENT ON COLUMN ry.clients.registration_date IS 'Fecha de registro del cliente';
COMMENT ON COLUMN ry.clients.status IS 'Estado del cliente (activo/inactivo)';


-- ry.consultations definition

-- Drop table

-- DROP TABLE ry.consultations;

CREATE TABLE ry.consultations (
	id_consultation serial4 NOT NULL, -- Identificador único de la consulta
	appointments_id int4 NOT NULL, -- Referencia a la cita médica atendida
	veterinarians_id int4 NOT NULL, -- Referencia al veterinario que realizó la consulta
	symptoms varchar(200) NULL, -- Síntomas presentados por la mascota
	diagnosis varchar(250) NULL, -- Diagnóstico dado por el veterinario
	notes varchar(100) NULL, -- Notas adicionales de la consulta
	consultation_date timestamp DEFAULT now() NOT NULL, -- Fecha y hora en que se registró la consulta
	CONSTRAINT consultations_appointments_id_not_null NOT NULL appointments_id,
	CONSTRAINT consultations_consultation_date_not_null NOT NULL consultation_date,
	CONSTRAINT consultations_id_consultation_not_null NOT NULL id_consultation,
	CONSTRAINT consultations_pkey PRIMARY KEY (id_consultation),
	CONSTRAINT consultations_veterinarians_id_not_null NOT NULL veterinarians_id,
	CONSTRAINT uk_consultations_appointments_id UNIQUE (appointments_id)
);
COMMENT ON TABLE ry.consultations IS 'Resultado de una cita médica ya atendida (síntomas y diagnóstico)';

-- Column comments

COMMENT ON COLUMN ry.consultations.id_consultation IS 'Identificador único de la consulta';
COMMENT ON COLUMN ry.consultations.appointments_id IS 'Referencia a la cita médica atendida';
COMMENT ON COLUMN ry.consultations.veterinarians_id IS 'Referencia al veterinario que realizó la consulta';
COMMENT ON COLUMN ry.consultations.symptoms IS 'Síntomas presentados por la mascota';
COMMENT ON COLUMN ry.consultations.diagnosis IS 'Diagnóstico dado por el veterinario';
COMMENT ON COLUMN ry.consultations.notes IS 'Notas adicionales de la consulta';
COMMENT ON COLUMN ry.consultations.consultation_date IS 'Fecha y hora en que se registró la consulta';


-- ry.document_types definition

-- Drop table

-- DROP TABLE ry.document_types;

CREATE TABLE ry.document_types (
	id_document_type serial4 NOT NULL, -- Identificador único del tipo de documento
	name_type varchar(30) NOT NULL, -- Nombre del tipo de documento (ej. Cédula de ciudadanía)
	CONSTRAINT document_types_id_document_type_not_null NOT NULL id_document_type,
	CONSTRAINT document_types_name_type_not_null NOT NULL name_type,
	CONSTRAINT document_types_pkey PRIMARY KEY (id_document_type),
	CONSTRAINT uk_document_types_name_type UNIQUE (name_type)
);
COMMENT ON TABLE ry.document_types IS 'Tipos de documento de identidad disponibles';

-- Column comments

COMMENT ON COLUMN ry.document_types.id_document_type IS 'Identificador único del tipo de documento';
COMMENT ON COLUMN ry.document_types.name_type IS 'Nombre del tipo de documento (ej. Cédula de ciudadanía)';


-- ry.employees definition

-- Drop table

-- DROP TABLE ry.employees;

CREATE TABLE ry.employees (
	id_employees serial4 NOT NULL, -- Identificador único del empleado
	profiles_id int4 NOT NULL, -- Referencia al perfil del empleado
	employees_code varchar(30) NOT NULL, -- Código interno del empleado
	"position" varchar(100) NULL, -- Cargo del empleado
	status varchar(20) NOT NULL, -- Estado del empleado (activo/inactivo)
	CONSTRAINT employees_employees_code_not_null NOT NULL employees_code,
	CONSTRAINT employees_id_employees_not_null NOT NULL id_employees,
	CONSTRAINT employees_pkey PRIMARY KEY (id_employees),
	CONSTRAINT employees_profiles_id_not_null NOT NULL profiles_id,
	CONSTRAINT employees_status_not_null NOT NULL status,
	CONSTRAINT uk_employees_employee_code UNIQUE (employees_code),
	CONSTRAINT uk_employees_profile_id UNIQUE (profiles_id)
);
COMMENT ON TABLE ry.employees IS 'Empleados administrativos/operativos de la veterinaria';

-- Column comments

COMMENT ON COLUMN ry.employees.id_employees IS 'Identificador único del empleado';
COMMENT ON COLUMN ry.employees.profiles_id IS 'Referencia al perfil del empleado';
COMMENT ON COLUMN ry.employees.employees_code IS 'Código interno del empleado';
COMMENT ON COLUMN ry.employees."position" IS 'Cargo del empleado';
COMMENT ON COLUMN ry.employees.status IS 'Estado del empleado (activo/inactivo)';


-- ry.medical_appointments definition

-- Drop table

-- DROP TABLE ry.medical_appointments;

CREATE TABLE ry.medical_appointments (
	id_medical_appoiments serial4 NOT NULL, -- Identificador único de la cita médica
	pets_id int4 NOT NULL, -- Referencia a la mascota citada
	veterinarians_id int4 NOT NULL, -- Referencia al veterinario asignado
	appointment_date date NOT NULL, -- Fecha de la cita
	available_date date NULL, -- Fecha disponible alternativa
	reason_appointment varchar(150) NULL, -- Motivo de la cita
	start_time time NULL, -- Hora de inicio de la cita
	end_time time NULL, -- Hora de finalización de la cita
	status varchar(20) NOT NULL, -- Estado de la cita (pendiente, completada, cancelada)
	CONSTRAINT medical_appointments_appointment_date_not_null NOT NULL appointment_date,
	CONSTRAINT medical_appointments_id_medical_appoiments_not_null NOT NULL id_medical_appoiments,
	CONSTRAINT medical_appointments_pets_id_not_null NOT NULL pets_id,
	CONSTRAINT medical_appointments_pkey PRIMARY KEY (id_medical_appoiments),
	CONSTRAINT medical_appointments_status_not_null NOT NULL status,
	CONSTRAINT medical_appointments_veterinarians_id_not_null NOT NULL veterinarians_id
);
COMMENT ON TABLE ry.medical_appointments IS 'Citas médicas agendadas entre una mascota y un veterinario';

-- Column comments

COMMENT ON COLUMN ry.medical_appointments.id_medical_appoiments IS 'Identificador único de la cita médica';
COMMENT ON COLUMN ry.medical_appointments.pets_id IS 'Referencia a la mascota citada';
COMMENT ON COLUMN ry.medical_appointments.veterinarians_id IS 'Referencia al veterinario asignado';
COMMENT ON COLUMN ry.medical_appointments.appointment_date IS 'Fecha de la cita';
COMMENT ON COLUMN ry.medical_appointments.available_date IS 'Fecha disponible alternativa';
COMMENT ON COLUMN ry.medical_appointments.reason_appointment IS 'Motivo de la cita';
COMMENT ON COLUMN ry.medical_appointments.start_time IS 'Hora de inicio de la cita';
COMMENT ON COLUMN ry.medical_appointments.end_time IS 'Hora de finalización de la cita';
COMMENT ON COLUMN ry.medical_appointments.status IS 'Estado de la cita (pendiente, completada, cancelada)';


-- ry.medical_records definition

-- Drop table

-- DROP TABLE ry.medical_records;

CREATE TABLE ry.medical_records (
	id_medical_records serial4 NOT NULL, -- Identificador único de la historia clínica
	pets_id int4 NOT NULL, -- Referencia a la mascota dueña de la historia clínica
	created_at timestamp DEFAULT now() NOT NULL, -- Fecha de creación del registro
	observations text NULL, -- Observaciones generales de la historia clínica
	CONSTRAINT medical_records_created_at_not_null NOT NULL created_at,
	CONSTRAINT medical_records_id_medical_records_not_null NOT NULL id_medical_records,
	CONSTRAINT medical_records_pets_id_not_null NOT NULL pets_id,
	CONSTRAINT medical_records_pkey PRIMARY KEY (id_medical_records)
);
COMMENT ON TABLE ry.medical_records IS 'Historia clínica de cada mascota';

-- Column comments

COMMENT ON COLUMN ry.medical_records.id_medical_records IS 'Identificador único de la historia clínica';
COMMENT ON COLUMN ry.medical_records.pets_id IS 'Referencia a la mascota dueña de la historia clínica';
COMMENT ON COLUMN ry.medical_records.created_at IS 'Fecha de creación del registro';
COMMENT ON COLUMN ry.medical_records.observations IS 'Observaciones generales de la historia clínica';


-- ry.medical_records_consultations definition

-- Drop table

-- DROP TABLE ry.medical_records_consultations;

CREATE TABLE ry.medical_records_consultations (
	id serial4 NOT NULL, -- Identificador único de la relación
	medical_records_id int4 NOT NULL, -- Referencia a la historia clínica
	consultations_id int4 NOT NULL, -- Referencia a la consulta asociada
	CONSTRAINT medical_records_consultations_consultations_id_not_null NOT NULL consultations_id,
	CONSTRAINT medical_records_consultations_id_not_null NOT NULL id,
	CONSTRAINT medical_records_consultations_medical_records_id_not_null NOT NULL medical_records_id,
	CONSTRAINT medical_records_consultations_pkey PRIMARY KEY (id)
);
COMMENT ON TABLE ry.medical_records_consultations IS 'Relación entre la historia clínica y las consultas realizadas';

-- Column comments

COMMENT ON COLUMN ry.medical_records_consultations.id IS 'Identificador único de la relación';
COMMENT ON COLUMN ry.medical_records_consultations.medical_records_id IS 'Referencia a la historia clínica';
COMMENT ON COLUMN ry.medical_records_consultations.consultations_id IS 'Referencia a la consulta asociada';


-- ry.pet_services definition

-- Drop table

-- DROP TABLE ry.pet_services;

CREATE TABLE ry.pet_services (
	id_pet_service serial4 NOT NULL, -- Identificador único del servicio prestado
	pets_id int4 NOT NULL, -- Referencia a la mascota atendida
	services_id int4 NOT NULL, -- Referencia al servicio prestado
	employees_id int4 NOT NULL, -- Referencia al empleado que ejecutó el servicio
	services_appoiments_id int4 NOT NULL, -- Referencia obligatoria a la cita de servicio que originó este registro
	service_date timestamp NOT NULL, -- Fecha y hora en que se ejecutó el servicio
	status varchar(20) NOT NULL, -- Estado del servicio prestado (completado, cancelado, etc.)
	CONSTRAINT pet_services_employees_id_not_null NOT NULL employees_id,
	CONSTRAINT pet_services_id_pet_service_not_null NOT NULL id_pet_service,
	CONSTRAINT pet_services_pets_id_not_null NOT NULL pets_id,
	CONSTRAINT pet_services_pkey PRIMARY KEY (id_pet_service),
	CONSTRAINT pet_services_service_date_not_null NOT NULL service_date,
	CONSTRAINT pet_services_services_appoiments_id_not_null NOT NULL services_appoiments_id,
	CONSTRAINT pet_services_services_id_not_null NOT NULL services_id,
	CONSTRAINT pet_services_status_not_null NOT NULL status
);
COMMENT ON TABLE ry.pet_services IS 'Registro del servicio efectivamente prestado a una mascota, originado en una cita de servicio';

-- Column comments

COMMENT ON COLUMN ry.pet_services.id_pet_service IS 'Identificador único del servicio prestado';
COMMENT ON COLUMN ry.pet_services.pets_id IS 'Referencia a la mascota atendida';
COMMENT ON COLUMN ry.pet_services.services_id IS 'Referencia al servicio prestado';
COMMENT ON COLUMN ry.pet_services.employees_id IS 'Referencia al empleado que ejecutó el servicio';
COMMENT ON COLUMN ry.pet_services.services_appoiments_id IS 'Referencia obligatoria a la cita de servicio que originó este registro';
COMMENT ON COLUMN ry.pet_services.service_date IS 'Fecha y hora en que se ejecutó el servicio';
COMMENT ON COLUMN ry.pet_services.status IS 'Estado del servicio prestado (completado, cancelado, etc.)';


-- ry.pets definition

-- Drop table

-- DROP TABLE ry.pets;

CREATE TABLE ry.pets (
	id_pets serial4 NOT NULL, -- Identificador único de la mascota
	clients_id int4 NOT NULL, -- Referencia al cliente dueño de la mascota
	pets_name varchar(50) NOT NULL, -- Nombre de la mascota
	species varchar(50) NOT NULL, -- Especie de la mascota (perro, gato, etc.)
	breed varchar(50) NULL, -- Raza de la mascota
	weight float8 NULL, -- Peso de la mascota en kilogramos
	photo_url varchar(150) NULL, -- URL de la foto de la mascota
	birth_date date NULL, -- Fecha de nacimiento de la mascota
	gender varchar(20) NULL, -- Sexo de la mascota
	CONSTRAINT pets_clients_id_not_null NOT NULL clients_id,
	CONSTRAINT pets_id_pets_not_null NOT NULL id_pets,
	CONSTRAINT pets_pets_name_not_null NOT NULL pets_name,
	CONSTRAINT pets_pkey PRIMARY KEY (id_pets),
	CONSTRAINT pets_species_not_null NOT NULL species
);
COMMENT ON TABLE ry.pets IS 'Mascotas registradas, asociadas a un cliente';

-- Column comments

COMMENT ON COLUMN ry.pets.id_pets IS 'Identificador único de la mascota';
COMMENT ON COLUMN ry.pets.clients_id IS 'Referencia al cliente dueño de la mascota';
COMMENT ON COLUMN ry.pets.pets_name IS 'Nombre de la mascota';
COMMENT ON COLUMN ry.pets.species IS 'Especie de la mascota (perro, gato, etc.)';
COMMENT ON COLUMN ry.pets.breed IS 'Raza de la mascota';
COMMENT ON COLUMN ry.pets.weight IS 'Peso de la mascota en kilogramos';
COMMENT ON COLUMN ry.pets.photo_url IS 'URL de la foto de la mascota';
COMMENT ON COLUMN ry.pets.birth_date IS 'Fecha de nacimiento de la mascota';
COMMENT ON COLUMN ry.pets.gender IS 'Sexo de la mascota';


-- ry.profiles definition

-- Drop table

-- DROP TABLE ry.profiles;

CREATE TABLE ry.profiles (
	id_profile serial4 NOT NULL, -- Identificador único del perfil
	users_id int4 NOT NULL, -- Referencia al usuario dueño del perfil
	document_types_id int4 NOT NULL, -- Referencia al tipo de documento
	phone varchar(20) NULL, -- Teléfono de contacto
	first_name varchar(50) NOT NULL, -- Primer nombre
	second_name varchar(50) NULL, -- Segundo nombre
	last_name varchar(50) NOT NULL, -- Primer apellido
	second_last_name varchar(50) NULL, -- Segundo apellido
	document_number varchar(30) NOT NULL, -- Número de documento de identidad
	CONSTRAINT profiles_document_number_not_null NOT NULL document_number,
	CONSTRAINT profiles_document_types_id_not_null NOT NULL document_types_id,
	CONSTRAINT profiles_first_name_not_null NOT NULL first_name,
	CONSTRAINT profiles_id_profile_not_null NOT NULL id_profile,
	CONSTRAINT profiles_last_name_not_null NOT NULL last_name,
	CONSTRAINT profiles_pkey PRIMARY KEY (id_profile),
	CONSTRAINT profiles_users_id_not_null NOT NULL users_id,
	CONSTRAINT uk_profiles_document_number UNIQUE (document_number)
);
COMMENT ON TABLE ry.profiles IS 'Datos personales asociados a cada usuario';

-- Column comments

COMMENT ON COLUMN ry.profiles.id_profile IS 'Identificador único del perfil';
COMMENT ON COLUMN ry.profiles.users_id IS 'Referencia al usuario dueño del perfil';
COMMENT ON COLUMN ry.profiles.document_types_id IS 'Referencia al tipo de documento';
COMMENT ON COLUMN ry.profiles.phone IS 'Teléfono de contacto';
COMMENT ON COLUMN ry.profiles.first_name IS 'Primer nombre';
COMMENT ON COLUMN ry.profiles.second_name IS 'Segundo nombre';
COMMENT ON COLUMN ry.profiles.last_name IS 'Primer apellido';
COMMENT ON COLUMN ry.profiles.second_last_name IS 'Segundo apellido';
COMMENT ON COLUMN ry.profiles.document_number IS 'Número de documento de identidad';


-- ry.roles definition

-- Drop table

-- DROP TABLE ry.roles;

CREATE TABLE ry.roles (
	id_roles serial4 NOT NULL, -- Identificador único del rol
	name_roles varchar(30) NOT NULL, -- Nombre del rol
	CONSTRAINT roles_id_roles_not_null NOT NULL id_roles,
	CONSTRAINT roles_name_roles_not_null NOT NULL name_roles,
	CONSTRAINT roles_pkey PRIMARY KEY (id_roles)
);
COMMENT ON TABLE ry.roles IS 'Roles de acceso al sistema (ej. Administrador, Recepcionista)';

-- Column comments

COMMENT ON COLUMN ry.roles.id_roles IS 'Identificador único del rol';
COMMENT ON COLUMN ry.roles.name_roles IS 'Nombre del rol';


-- ry.services definition

-- Drop table

-- DROP TABLE ry.services;

CREATE TABLE ry.services (
	id_service serial4 NOT NULL, -- Identificador único del servicio
	"name" varchar(100) NOT NULL, -- Nombre del servicio
	description varchar(200) NULL, -- Descripción del servicio
	price numeric(10, 2) NOT NULL, -- Precio del servicio
	status varchar(20) NOT NULL, -- Estado del servicio (activo/inactivo)
	CONSTRAINT services_id_service_not_null NOT NULL id_service,
	CONSTRAINT services_name_not_null NOT NULL name,
	CONSTRAINT services_pkey PRIMARY KEY (id_service),
	CONSTRAINT services_price_not_null NOT NULL price,
	CONSTRAINT services_status_not_null NOT NULL status,
	CONSTRAINT uk_services_name UNIQUE (name)
);
COMMENT ON TABLE ry.services IS 'Catálogo de servicios que ofrece la veterinaria';

-- Column comments

COMMENT ON COLUMN ry.services.id_service IS 'Identificador único del servicio';
COMMENT ON COLUMN ry.services."name" IS 'Nombre del servicio';
COMMENT ON COLUMN ry.services.description IS 'Descripción del servicio';
COMMENT ON COLUMN ry.services.price IS 'Precio del servicio';
COMMENT ON COLUMN ry.services.status IS 'Estado del servicio (activo/inactivo)';


-- ry.services_appoiments definition

-- Drop table

-- DROP TABLE ry.services_appoiments;

CREATE TABLE ry.services_appoiments (
	id_services_appoiment serial4 NOT NULL, -- Identificador único de la cita de servicio
	pets_id int4 NOT NULL, -- Referencia a la mascota citada
	employees_id int4 NOT NULL, -- Referencia al empleado asignado
	appoiment_date date NOT NULL, -- Fecha de la cita de servicio
	appoiment_time time NOT NULL, -- Hora de la cita de servicio
	status varchar(20) NOT NULL, -- Estado de la cita de servicio (confirmada, cancelada, etc.)
	CONSTRAINT services_appoiments_appoiment_date_not_null NOT NULL appoiment_date,
	CONSTRAINT services_appoiments_appoiment_time_not_null NOT NULL appoiment_time,
	CONSTRAINT services_appoiments_employees_id_not_null NOT NULL employees_id,
	CONSTRAINT services_appoiments_id_services_appoiment_not_null NOT NULL id_services_appoiment,
	CONSTRAINT services_appoiments_pets_id_not_null NOT NULL pets_id,
	CONSTRAINT services_appoiments_pkey PRIMARY KEY (id_services_appoiment),
	CONSTRAINT services_appoiments_status_not_null NOT NULL status
);
COMMENT ON TABLE ry.services_appoiments IS 'Citas agendadas para un servicio (baño, vacuna, etc.), distintas a las citas médicas';

-- Column comments

COMMENT ON COLUMN ry.services_appoiments.id_services_appoiment IS 'Identificador único de la cita de servicio';
COMMENT ON COLUMN ry.services_appoiments.pets_id IS 'Referencia a la mascota citada';
COMMENT ON COLUMN ry.services_appoiments.employees_id IS 'Referencia al empleado asignado';
COMMENT ON COLUMN ry.services_appoiments.appoiment_date IS 'Fecha de la cita de servicio';
COMMENT ON COLUMN ry.services_appoiments.appoiment_time IS 'Hora de la cita de servicio';
COMMENT ON COLUMN ry.services_appoiments.status IS 'Estado de la cita de servicio (confirmada, cancelada, etc.)';


-- ry.treatments definition

-- Drop table

-- DROP TABLE ry.treatments;

CREATE TABLE ry.treatments (
	id_treatments serial4 NOT NULL, -- Identificador único del tratamiento
	consultations_id int4 NOT NULL, -- Referencia a la consulta que originó el tratamiento
	medicine varchar(150) NULL, -- Medicamento recetado
	indications varchar(200) NULL, -- Indicaciones de uso del medicamento
	durations varchar(100) NULL, -- Duración del tratamiento
	observations text NULL, -- Observaciones adicionales del tratamiento
	CONSTRAINT treatments_consultations_id_not_null NOT NULL consultations_id,
	CONSTRAINT treatments_id_treatments_not_null NOT NULL id_treatments,
	CONSTRAINT treatments_pkey PRIMARY KEY (id_treatments)
);
COMMENT ON TABLE ry.treatments IS 'Tratamientos recetados a partir de una consulta';

-- Column comments

COMMENT ON COLUMN ry.treatments.id_treatments IS 'Identificador único del tratamiento';
COMMENT ON COLUMN ry.treatments.consultations_id IS 'Referencia a la consulta que originó el tratamiento';
COMMENT ON COLUMN ry.treatments.medicine IS 'Medicamento recetado';
COMMENT ON COLUMN ry.treatments.indications IS 'Indicaciones de uso del medicamento';
COMMENT ON COLUMN ry.treatments.durations IS 'Duración del tratamiento';
COMMENT ON COLUMN ry.treatments.observations IS 'Observaciones adicionales del tratamiento';


-- ry.user_rol definition

-- Drop table

-- DROP TABLE ry.user_rol;

CREATE TABLE ry.user_rol (
	id_user int4 NOT NULL, -- Referencia al usuario
	id_rol int4 NOT NULL, -- Referencia al rol asignado
	CONSTRAINT pk_user_rol PRIMARY KEY (id_user, id_rol),
	CONSTRAINT user_rol_id_rol_not_null NOT NULL id_rol,
	CONSTRAINT user_rol_id_user_not_null NOT NULL id_user
);
COMMENT ON TABLE ry.user_rol IS 'Relación N:M entre usuarios y roles';

-- Column comments

COMMENT ON COLUMN ry.user_rol.id_user IS 'Referencia al usuario';
COMMENT ON COLUMN ry.user_rol.id_rol IS 'Referencia al rol asignado';


-- ry.users definition

-- Drop table

-- DROP TABLE ry.users;

CREATE TABLE ry.users (
	id_users serial4 NOT NULL, -- Identificador único del usuario
	users_name varchar(50) NOT NULL, -- Nombre de usuario para iniciar sesión
	email varchar(50) NOT NULL, -- Correo electrónico del usuario
	"password" varchar(150) NOT NULL, -- Contraseña encriptada del usuario
	status varchar(20) NOT NULL, -- Estado de la cuenta (activo/inactivo)
	login varchar(50) NULL, -- Último login registrado
	activation_key varchar(20) NULL, -- Llave de activación de la cuenta
	reset_key varchar(20) NULL, -- Llave temporal para restablecer contraseña
	reset_date date NULL, -- Fecha en que se solicitó el restablecimiento de contraseña
	CONSTRAINT uk_users_email UNIQUE (email),
	CONSTRAINT uk_users_users_name UNIQUE (users_name),
	CONSTRAINT users_email_not_null NOT NULL email,
	CONSTRAINT users_id_users_not_null NOT NULL id_users,
	CONSTRAINT users_password_not_null NOT NULL password,
	CONSTRAINT users_pkey PRIMARY KEY (id_users),
	CONSTRAINT users_status_not_null NOT NULL status,
	CONSTRAINT users_users_name_not_null NOT NULL users_name
);
COMMENT ON TABLE ry.users IS 'Cuentas de acceso al sistema';

-- Column comments

COMMENT ON COLUMN ry.users.id_users IS 'Identificador único del usuario';
COMMENT ON COLUMN ry.users.users_name IS 'Nombre de usuario para iniciar sesión';
COMMENT ON COLUMN ry.users.email IS 'Correo electrónico del usuario';
COMMENT ON COLUMN ry.users."password" IS 'Contraseña encriptada del usuario';
COMMENT ON COLUMN ry.users.status IS 'Estado de la cuenta (activo/inactivo)';
COMMENT ON COLUMN ry.users.login IS 'Último login registrado';
COMMENT ON COLUMN ry.users.activation_key IS 'Llave de activación de la cuenta';
COMMENT ON COLUMN ry.users.reset_key IS 'Llave temporal para restablecer contraseña';
COMMENT ON COLUMN ry.users.reset_date IS 'Fecha en que se solicitó el restablecimiento de contraseña';


-- ry.veterinarians definition

-- Drop table

-- DROP TABLE ry.veterinarians;

CREATE TABLE ry.veterinarians (
	id_vets serial4 NOT NULL, -- Identificador único del veterinario
	profiles_id int4 NOT NULL, -- Referencia al perfil del veterinario
	professional_license varchar(50) NOT NULL, -- Número de tarjeta/licencia profesional
	speciality varchar(50) NULL, -- Especialidad médica del veterinario
	status varchar(20) NOT NULL, -- Estado del veterinario (activo/inactivo)
	CONSTRAINT uk_vets_professional_license UNIQUE (professional_license),
	CONSTRAINT uk_vets_profile_id UNIQUE (profiles_id),
	CONSTRAINT veterinarians_id_vets_not_null NOT NULL id_vets,
	CONSTRAINT veterinarians_pkey PRIMARY KEY (id_vets),
	CONSTRAINT veterinarians_professional_license_not_null NOT NULL professional_license,
	CONSTRAINT veterinarians_profiles_id_not_null NOT NULL profiles_id,
	CONSTRAINT veterinarians_status_not_null NOT NULL status
);
COMMENT ON TABLE ry.veterinarians IS 'Veterinarios que atienden citas y consultas';

-- Column comments

COMMENT ON COLUMN ry.veterinarians.id_vets IS 'Identificador único del veterinario';
COMMENT ON COLUMN ry.veterinarians.profiles_id IS 'Referencia al perfil del veterinario';
COMMENT ON COLUMN ry.veterinarians.professional_license IS 'Número de tarjeta/licencia profesional';
COMMENT ON COLUMN ry.veterinarians.speciality IS 'Especialidad médica del veterinario';
COMMENT ON COLUMN ry.veterinarians.status IS 'Estado del veterinario (activo/inactivo)';