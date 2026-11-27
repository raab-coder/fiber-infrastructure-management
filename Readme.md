# Fiber Infrastructure Management System

**GIS-Based Fiber-Optic Infrastructure Planning, Execution, Monitoring and Management**

An integrated geospatial solution designed and developed to support the complete lifecycle of fiber-optic infrastructure deployment projects, from initial planning and field execution to monitoring, progress tracking and project completion.

The system combines GIS technologies, spatial database management, database automation and mobile field operations in a centralized infrastructure management environment.

---

## 1. Project Design and Individual Technical Contribution

This solution was independently conceived, designed and developed by me, based on real telecommunications infrastructure management requirements.

Drawing on my professional experience in geospatial systems, cartography, telecommunications and infrastructure project coordination, I identified operational needs and translated them into a functional GIS-based management solution.

I was responsible for the technical design, configuration and implementation of the system, including:

- Design and implementation of the PostgreSQL/PostGIS spatial database architecture.
- Definition of relational structures, domains, constraints and spatial data relationships.
- Development of SQL functions, triggers, views and automated operational processes.
- Configuration of QGIS projects, cartographic styles and infrastructure visualization.
- Integration of QField into field data collection workflows.
- Development of infrastructure monitoring and project progress-tracking processes.
- Cartographic georeferencing and vector data preparation.
- Development of auxiliary Python tools for data preparation and organization.

The project demonstrates my ability to independently analyze operational requirements, design technical architectures, integrate different technologies and develop practical solutions for telecommunications infrastructure management.

## 2. Project Background

The system originated from a real operational requirement within a telecommunications infrastructure company.

The objective was to develop an integrated GIS solution capable of supporting technical and operational teams throughout the different stages of fiber-optic infrastructure deployment.

Rather than using GIS exclusively for mapping and visualization, the solution was designed to support operational management, infrastructure control and project progress monitoring.

The system brings together spatial information, relational database structures, automated processes and field operations within a unified environment.

## 3. Main Objectives

- Centralize fiber-optic infrastructure information in a spatial database.
- Support planning and coordination of infrastructure deployment activities.
- Provide geospatial tools for locating and identifying infrastructure components.
- Monitor project execution and infrastructure deployment progress.
- Automate operational processes through database functions and triggers.
- Integrate office-based GIS management with mobile field data collection.
- Establish a technical foundation for future network connectivity and impact analysis.

## 4. System Architecture and Technologies

The solution integrates the following technologies:

| Technology | Purpose |
|---|---|
| QGIS | Geospatial visualization and infrastructure management |
| PostgreSQL | Relational database management |
| PostGIS | Spatial data storage and spatial operations |
| QField | Mobile GIS and field data collection |
| SQL | Database design, queries and process automation |
| Python | Auxiliary data preparation and organization |

### Centralized Spatial Database

Spatial features and their associated attribute information are maintained centrally in PostgreSQL/PostGIS.

Vector datasets are not managed as separate external data sources. The spatial database serves as the central repository for infrastructure information.

QGIS provides the desktop GIS environment, while QField supports the mobile field workflow.

Database functions, triggers and views implement predefined operational rules and automate specific processes.

## 4.1. GIS System Visualization

### General Infrastructure Overview

The first view provides a territorial overview of the project, showing the location of the fiber-optic cabinet within its geographic context.

![General Infrastructure Overview](screenshots/sig_1.png)

### Detailed Infrastructure View

The second view focuses on the sample work area, showing the geographic detail and the infrastructure associated with the selected cabinet.

![Detailed Infrastructure View](screenshots/sig_2.png)

## 5. Infrastructure Data Model

The database was structured to represent the main components and relationships of a fiber-optic infrastructure network.

The conceptual infrastructure hierarchy includes:

- **Cabinets (Armadi)**
- **Splice Closures (Giunti)**
- **Fiber Distribution Points (PTE)**
- Associated infrastructure elements and operational records.

The database design includes relational tables, spatial geometries, domains, constraints, views, functions and triggers.

An Entity Relationship Diagram (ERD) is included in the repository to illustrate the database structure.

![Infrastructure Database ERD](database/documentation/infrastructure_schema_erd.png)

## 6. Operational Workflow

The system supports the complete infrastructure deployment project lifecycle.

### 6.1 Planning

Organization and preparation of infrastructure deployment activities, including the spatial information required by technical and operational teams.

### 6.2 Field Execution

Use of GIS tools and mobile field workflows to locate, identify and document infrastructure components and installation activities.

### 6.3 Monitoring and Progress Tracking

Geospatial monitoring of infrastructure deployment and operational progress.

The database supports the calculation and monitoring of work completion indicators at different infrastructure levels.

### 6.4 Database Automation

SQL functions and triggers execute predefined operations according to the internal business rules and operational workflows.

These mechanisms support the updating of infrastructure records, the execution of related database operations and the calculation of progress indicators.

### 6.5 Project Completion

Verification and consolidation of infrastructure information and completion status, providing a structured record of the completed work.

## 7. Cartographic Processing and Geospatial Data Preparation

The project involved processing technical cartographic documentation that was originally received without the required georeferencing information.

The workflow included:

1. Georeferencing of original cartographic plans.
2. Extraction and digitization of vector information.
3. Reproduction of cartographic symbology.
4. Integration of spatial information into QGIS.
5. Centralization of vector data in PostgreSQL/PostGIS.

This process transformed cartographic documentation into structured geospatial information suitable for infrastructure management and spatial analysis.

## 8. Mobile GIS and Field Operations

QField was integrated into the solution to support mobile access to geospatial information and field data collection.

The field workflow was designed to connect operational activities with the infrastructure information managed by the GIS environment.

The repository also includes technical documentation related to PTE field implementation procedures.

### QField Mobile Application

The project integrates QField to support mobile GIS operations and field data collection.

**General Mobile GIS View**

<p align="center">
  <img src="screenshots/Screenshot_20261127_124610.jpg" width="280" height="480" style="object-fit: contain;" alt="QField General Mobile GIS View">
</p>

**Infrastructure Attribute Data Collection**

<p align="center">
  <img src="screenshots/Screenshot_20261127_124720.jpg" width="280" height="480" style="object-fit: contain;" alt="QField Infrastructure Attribute Data">
</p>

These views demonstrate the use of the mobile GIS environment for accessing infrastructure information and managing spatial attribute data during field operations.

## 9. Python Utilities

Auxiliary Python scripts were developed to support data preparation and organization.

These tools include:

- Excel data preparation for PostgreSQL.
- PDF data extraction and conversion to Excel.
- Image file renaming and organization.

These utilities complement the main GIS and database architecture.

## 10. Planned Development: Network Impact Analysis

A second development phase was planned to extend the system with network topology and connectivity analysis.

The objective was to evaluate the potential impact of a network node failure by identifying:

- Dependent network segments.
- Affected infrastructure components.
- Potentially disconnected service points.
- Estimated numbers of affected users.
- Geographic areas potentially affected by a failure.

This functionality would extend the system beyond infrastructure project management toward network resilience assessment, connectivity analysis and operational impact evaluation.

**Development status:** Planned. This functionality is not presented as an implemented feature.

## 11. Development Environment

The solution was implemented and tested in a self-hosted development environment.

The architecture uses locally managed services and databases, without depending on public cloud infrastructure or an externally accessible IP address.

This environment allowed the integration, configuration and testing of the different GIS, database and field management components.

The repository documents the system architecture and its technical implementation.

## 12. Repository Structure

```text
fiber-infrastructure-management/
│
├── cartography/       Cartographic resources, maps and raster data
├── database/
│   ├── documentation/ Database diagrams and technical documentation
│   ├── exports/       Database schema and sample data
│   └── sql/           SQL scripts, functions, triggers and views
├── docs/              Technical and operational documentation
├── field_photos/      Infrastructure field photographs
├── qfield/            Mobile GIS project and field data
├── qgis/              QGIS project, styles and layouts
├── screenshots/       System screenshots and demonstrations
├── scripts/           Auxiliary Python utilities
└── README.md          Project documentation
```
## 13. Project Status

The core infrastructure management solution has been implemented and is operational in its intended local development environment.

The implemented components include:

- Centralized spatial database.
- Relational and spatial data model.
- Database functions, triggers and views.
- QGIS infrastructure management project.
- QField field data collection workflow.
- Cartographic processing and geospatial data integration.
- Infrastructure monitoring and progress tracking.

Network topology and impact analysis remain planned extensions.

## 14. Data and Documentation

This project originated from real telecommunications infrastructure management work.

The geospatial database, vector information, technical configuration and supporting materials reflect the development and implementation work performed for the solution.

Materials included in this repository must be reviewed to ensure that their publication does not infringe third-party rights or expose confidential business information, personal data or sensitive infrastructure details.

## 15. Professional Profile

**Roberto Arocha**

GIS Specialist | Geospatial Project Coordinator | Infrastructure and Spatial Database Management

Professional experience in GIS, cartography, geodesy, telecommunications infrastructure, spatial databases and technical project coordination.

Currently expanding technical competencies in Linux system administration, networking, Python and cybersecurity.

[LinkedIn Profile](https://www.linkedin.com/in/robertogeo/)