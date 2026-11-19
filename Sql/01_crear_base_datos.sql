/* =====================================================================
   01 - Creación de la base de datos y de las tablas (modelo en 3FN)
   Exportaciones de cobre (partida 7407100000) a América del Norte, 2023–2026
   Fuente: ADEX Data Trade – Aduanas Perú

   Orden de trabajo:
     1. Ejecutar este script (crea la base y las 18 tablas con PK y UK).
     2. Importar las 18 hojas del Excel Normalizado.xls en sus tablas.
     3. Ejecutar 02_claves_foraneas.sql (crea las FK y valida la carga).

   Las claves foráneas se crean DESPUÉS de importar para que el asistente
   de importación no falle por el orden en que carga las tablas.
   ===================================================================== */

CREATE DATABASE ExportacionesCobre;
GO

USE ExportacionesCobre;
GO

/* ---------- Ubicación ---------- */
CREATE TABLE dbo.Continente (
    IdContinente    INT           NOT NULL,
    Continente      NVARCHAR(50)  NOT NULL,
    CONSTRAINT PK_Continente PRIMARY KEY (IdContinente),
    CONSTRAINT UK_Continente UNIQUE (Continente)
);

CREATE TABLE dbo.Pais (
    IdPais          INT           NOT NULL,
    Pais            NVARCHAR(50)  NOT NULL,
    IdContinente    INT           NOT NULL,
    CONSTRAINT PK_Pais PRIMARY KEY (IdPais),
    CONSTRAINT UK_Pais UNIQUE (Pais)
);

CREATE TABLE dbo.Region (
    IdRegion        INT           NOT NULL,
    Region          NVARCHAR(50)  NOT NULL,
    CONSTRAINT PK_Region PRIMARY KEY (IdRegion),
    CONSTRAINT UK_Region UNIQUE (Region)
);

/* ---------- Empresa exportadora ---------- */
CREATE TABLE dbo.Empresa (
    RUC             BIGINT        NOT NULL,
    RazonSocial     NVARCHAR(150) NOT NULL,
    CONSTRAINT PK_Empresa PRIMARY KEY (RUC)
);

/* ---------- Operadores logísticos ---------- */
CREATE TABLE dbo.Aduana (
    IdAduana        INT           NOT NULL,
    Aduana          NVARCHAR(100) NOT NULL,
    CONSTRAINT PK_Aduana PRIMARY KEY (IdAduana),
    CONSTRAINT UK_Aduana UNIQUE (Aduana)
);

CREATE TABLE dbo.AgenteAduana (
    IdAgenteAduana  INT           NOT NULL,
    AgenteAduana    NVARCHAR(150) NOT NULL,
    CONSTRAINT PK_AgenteAduana PRIMARY KEY (IdAgenteAduana),
    CONSTRAINT UK_AgenteAduana UNIQUE (AgenteAduana)
);

CREATE TABLE dbo.EmpresaTransporte (
    IdEmpresaTransporte INT           NOT NULL,
    EmpresaTransporte   NVARCHAR(150) NOT NULL,
    CONSTRAINT PK_EmpresaTransporte PRIMARY KEY (IdEmpresaTransporte),
    CONSTRAINT UK_EmpresaTransporte UNIQUE (EmpresaTransporte)
);

CREATE TABLE dbo.Almacen (
    IdAlmacen       INT           NOT NULL,
    Almacen         NVARCHAR(150) NOT NULL,
    CONSTRAINT PK_Almacen PRIMARY KEY (IdAlmacen),
    CONSTRAINT UK_Almacen UNIQUE (Almacen)
);

CREATE TABLE dbo.Puerto (
    IdPuerto        INT           NOT NULL,
    Puerto          NVARCHAR(100) NOT NULL,
    CONSTRAINT PK_Puerto PRIMARY KEY (IdPuerto),
    CONSTRAINT UK_Puerto UNIQUE (Puerto)
);

CREATE TABLE dbo.ViaTransporte (
    IdViaTransporte INT           NOT NULL,
    ViaTransporte   NVARCHAR(50)  NOT NULL,
    CONSTRAINT PK_ViaTransporte PRIMARY KEY (IdViaTransporte),
    CONSTRAINT UK_ViaTransporte UNIQUE (ViaTransporte)
);

/* ---------- Producto ---------- */
CREATE TABLE dbo.Sector (
    IdSector        INT           NOT NULL,
    Sector          NVARCHAR(100) NOT NULL,
    CONSTRAINT PK_Sector PRIMARY KEY (IdSector),
    CONSTRAINT UK_Sector UNIQUE (Sector)
);

CREATE TABLE dbo.Subsector (
    IdSubsector     INT           NOT NULL,
    Subsector       NVARCHAR(100) NOT NULL,
    IdSector        INT           NOT NULL,
    CONSTRAINT PK_Subsector PRIMARY KEY (IdSubsector)
);

CREATE TABLE dbo.Partida (
    Partida                 BIGINT        NOT NULL,
    DescripcionArancelaria  NVARCHAR(200) NOT NULL,
    IdSubsector             INT           NOT NULL,
    CONSTRAINT PK_Partida PRIMARY KEY (Partida)
);

CREATE TABLE dbo.UnidadMedida (
    IdUnidadMedida  INT           NOT NULL,
    UnidadMedida    NVARCHAR(50)  NOT NULL,
    CONSTRAINT PK_UnidadMedida PRIMARY KEY (IdUnidadMedida),
    CONSTRAINT UK_UnidadMedida UNIQUE (UnidadMedida)
);

CREATE TABLE dbo.Producto (
    IdProducto            INT           NOT NULL,
    DescripcionComercial  NVARCHAR(300) NOT NULL,
    Partida               BIGINT        NOT NULL,
    CONSTRAINT PK_Producto PRIMARY KEY (IdProducto),
    CONSTRAINT UK_Producto UNIQUE (DescripcionComercial, Partida)
);

/* ---------- Tiempo ---------- */
CREATE TABLE dbo.Tiempo (
    IdTiempo        INT           NOT NULL,
    FechaEmbarque   DATE          NOT NULL,
    Anio            SMALLINT      NOT NULL,
    Mes             TINYINT       NOT NULL,
    CONSTRAINT PK_Tiempo PRIMARY KEY (IdTiempo),
    CONSTRAINT UK_Tiempo UNIQUE (FechaEmbarque),
    CONSTRAINT CK_Tiempo_Mes CHECK (Mes BETWEEN 1 AND 12)
);

/* ---------- Hechos: cabecera (una fila por DUA) ---------- */
CREATE TABLE dbo.Embarque (
    IdEmbarque          INT     NOT NULL,
    DUA                 INT     NOT NULL,
    IdTiempo            INT     NOT NULL,
    RUC                 BIGINT  NOT NULL,
    IdRegion            INT     NOT NULL,
    IdPais              INT     NOT NULL,
    IdAduana            INT     NOT NULL,
    IdAgenteAduana      INT     NOT NULL,
    IdEmpresaTransporte INT     NULL,      -- NULL = no declarado
    IdAlmacen           INT     NOT NULL,
    IdPuerto            INT     NULL,      -- NULL = no declarado
    IdViaTransporte     INT     NOT NULL,
    CONSTRAINT PK_Embarque PRIMARY KEY (IdEmbarque),
    CONSTRAINT UK_Embarque UNIQUE (DUA, IdTiempo)
);

/* ---------- Hechos: detalle (una fila por serie de la DUA) ---------- */
CREATE TABLE dbo.DetalleExportacion (
    IdDetalle       INT            NOT NULL,
    IdEmbarque      INT            NOT NULL,
    IdProducto      INT            NOT NULL,
    IdUnidadMedida  INT            NOT NULL,
    US_FOB          DECIMAL(14,2)  NOT NULL,
    PesoBrutoKg     DECIMAL(14,3)  NOT NULL,
    PesoNetoKg      DECIMAL(14,3)  NOT NULL,
    Cantidad        DECIMAL(14,3)  NOT NULL,
    CONSTRAINT PK_DetalleExportacion PRIMARY KEY (IdDetalle),
    CONSTRAINT CK_Detalle_Valores CHECK (US_FOB >= 0 AND PesoBrutoKg >= 0 AND PesoNetoKg >= 0 AND Cantidad >= 0)
);
GO
