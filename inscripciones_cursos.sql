INSERT INTO estudiantes (nombre, edad) VALUES
('Ana Pérez', 22),
('Luis Gómez', 25),
('María López', 20),
('Carlos Ruiz', 23),
('Sofía Díaz', 21);

INSERT INTO cursos (nombre, duracion) VALUES
('Programación Java', '3 meses'),
('Base de Datos', '2 meses'),
('Desarrollo Web', '4 semanas'),
('Inteligencia Artificial', '6 semanas');

INSERT INTO inscripciones (id_estudiante, id_curso) VALUES
(1, 1), (1, 2),
(2, 1), (2, 3),
(3, 2), (3, 4),
(4, 1), (4, 3),
(5, 2), (5, 4);

SELECT e.nombre AS estudiante, c.nombre AS curso
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id;

SELECT e.nombre
FROM estudiantes e
INNER JOIN inscripciones i ON e.id = i.id_estudiante
INNER JOIN cursos c ON i.id_curso = c.id
WHERE c.nombre = 'Base de Datos';

SELECT c.nombre AS curso
FROM cursos c
INNER JOIN inscripciones i ON c.id = i.id_curso
INNER JOIN estudiantes e ON i.id_estudiante = e.id
WHERE e.nombre = 'Ana Pérez';

SELECT c.nombre AS curso, COUNT(i.id_estudiante) AS num_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre;

SELECT e.nombre
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;