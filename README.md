# Sistema de Gestión Académica en Microsoft Dynamics 365 Business Central

## Descripción

Este proyecto consiste en el desarrollo de una solución para Microsoft Dynamics 365 Business Central destinada a la gestión de un centro educativo. La aplicación permite administrar cursos, clases, estudiantes, matrículas, profesores, departamentos y personal no docente, integrando toda la información en un único sistema ERP.

Se han desarrollado tablas, páginas, campos calculados, FactBoxes, subformularios y un Role Center para centralizar la gestión académica y administrativa.

## Funcionamiento

* Gestión completa de entidades académicas (cursos, clases, estudiantes, profesores, departamentos y personal).
* Administración de matrículas con relaciones entre tablas.
* Navegación entre registros mediante páginas Card y List.
* Uso de FactBoxes para mostrar estadísticas relacionadas.
* Subformularios para visualizar datos vinculados.
* Campos calculados y CUEs en el Role Center.
* Acciones de navegación entre entidades relacionadas.
* Interfaz centralizada mediante Role Center para Secretaría.

## Estructura del proyecto

```text id="q3w8nv"
app.json
ClasesAsociadasFactbox.Page.al
ClaseStatsFactbox.Page.al
David Garcia_1.0.0.0.app
EstudiantesTutoriaSubForm.Page.al
ProfesorStatsFactbox.Page.al
SecretariaCue.Page.al
SecretariaCue.Table.al
SecretariaHeadline.Page.al
SecretariaRoleCenter.Page.al

.alpackages/
├── Microsoft_Application_20.0.37253.38230.app
├── Microsoft_Base Application_20.0.37253.38230.app
├── Microsoft_System Application_20.0.37253.38230.app
└── Microsoft_System_20.0.37114.38150.app

.snapshots/

.vscode/
├── launch.json
└── rad.json

Card/
├── ClasesCard.Page.al
├── ClaustroCard.Page.al
├── CursoCard.Page.al
├── DepartamentoCard.Page.al
├── EstudianteCard.Page.al
└── MatriculaCard.Page.al

Enum/
└── Sexo.Enum.al

Lists/
├── ClasesList.Page.al
├── ClaustroList.Page.al
├── CusosList.Page.al
├── DepartamentosList.Page.al
├── EstudiantesList.Page.al
├── MatriculasList.Page.al
└── PersonalList.Page.al

Tables/
├── Clases.Table.al
├── Claustro.Table.al
├── Cursos.Table.al
├── Departamentos.Table.al
├── Estudiantes.Table.al
├── Matriculas.Table.al
└── Personal.Table.al
```

## Tecnologías utilizadas

* Microsoft Dynamics 365 Business Central
* AL Language
* Visual Studio Code
* ERP Business Central
* Desarrollo de tablas y relaciones
* Páginas Card, List, FactBox y SubForm
* Role Center y CUEs
* Codeunits (estructura preparada)

## Autor

Desarrollado por David Garcia.