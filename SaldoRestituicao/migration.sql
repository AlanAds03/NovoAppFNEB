IF OBJECT_ID(N'[dbo].[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [dbo].[__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    CREATE TABLE [dbo].[ADS_tUsuario] (
        [UsuarioID] int NOT NULL IDENTITY,
        [Login] nvarchar(max) NOT NULL,
        [SupervisorID] int NULL,
        [SupervisorTemporarioID] int NULL,
        [NomeCompleto] nvarchar(300) NOT NULL,
        [UsuarioAtivo] bit NOT NULL,
        [DataCadastro] datetime2 NOT NULL,
        [DataAlteracao] datetime2 NOT NULL,
        [Perfil] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_ADS_tUsuario] PRIMARY KEY ([UsuarioID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    CREATE TABLE [dbo].[VersaoApp] (
        [Versao] nvarchar(450) NOT NULL,
        [DataImplantacao] datetime2 NULL,
        [CaminhoDiretorio] nvarchar(max) NULL,
        [Obsoleta] bit NOT NULL,
        CONSTRAINT [PK_VersaoApp] PRIMARY KEY ([Versao])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    CREATE TABLE [dbo].[ADS_tRevalidacao] (
        [Id] bigint NOT NULL IDENTITY,
        [CPf] nvarchar(max) NOT NULL,
        [Produto] nvarchar(max) NOT NULL,
        [Garantia] nvarchar(max) NOT NULL,
        [PercentualGarantia] decimal(18,2) NOT NULL,
        [DataVigenciaInicio] datetime2 NOT NULL,
        [DataVigenciaFim] datetime2 NOT NULL,
        [NumeroProposta] nvarchar(50) NOT NULL,
        [Status] nvarchar(50) NOT NULL DEFAULT N'Pendente',
        [DataCadastro] datetime2 NOT NULL,
        [DataAlteracao] datetime2 NULL,
        [Observacao] nvarchar(500) NULL,
        [UsuarioModelUsuarioID] int NULL,
        [UsuarioModelUsuarioID1] int NULL,
        CONSTRAINT [PK_ADS_tRevalidacao] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_ADS_tRevalidacao_ADS_tUsuario_UsuarioModelUsuarioID] FOREIGN KEY ([UsuarioModelUsuarioID]) REFERENCES [dbo].[ADS_tUsuario] ([UsuarioID]) ON DELETE SET NULL,
        CONSTRAINT [FK_ADS_tRevalidacao_ADS_tUsuario_UsuarioModelUsuarioID1] FOREIGN KEY ([UsuarioModelUsuarioID1]) REFERENCES [dbo].[ADS_tUsuario] ([UsuarioID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'UsuarioID', N'DataAlteracao', N'DataCadastro', N'Email', N'Login', N'NomeCompleto', N'Perfil', N'SupervisorID', N'SupervisorTemporarioID', N'UsuarioAtivo') AND [object_id] = OBJECT_ID(N'[dbo].[ADS_tUsuario]'))
        SET IDENTITY_INSERT [dbo].[ADS_tUsuario] ON;
    EXEC(N'INSERT INTO [dbo].[ADS_tUsuario] ([UsuarioID], [DataAlteracao], [DataCadastro], [Email], [Login], [NomeCompleto], [Perfil], [SupervisorID], [SupervisorTemporarioID], [UsuarioAtivo])
    VALUES (1, ''0001-01-01T00:00:00.0000000'', ''2026-04-29T14:15:40.9712638-03:00'', N''alan.a.lima@bradesco.com.br'', N''m581351'', N''Alan Aragao Lima'', N''Admin'', NULL, NULL, CAST(1 AS bit))');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'UsuarioID', N'DataAlteracao', N'DataCadastro', N'Email', N'Login', N'NomeCompleto', N'Perfil', N'SupervisorID', N'SupervisorTemporarioID', N'UsuarioAtivo') AND [object_id] = OBJECT_ID(N'[dbo].[ADS_tUsuario]'))
        SET IDENTITY_INSERT [dbo].[ADS_tUsuario] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Versao', N'CaminhoDiretorio', N'DataImplantacao', N'Obsoleta') AND [object_id] = OBJECT_ID(N'[dbo].[VersaoApp]'))
        SET IDENTITY_INSERT [dbo].[VersaoApp] ON;
    EXEC(N'INSERT INTO [dbo].[VersaoApp] ([Versao], [CaminhoDiretorio], [DataImplantacao], [Obsoleta])
    VALUES (N''1.0.5.3'', N'''', ''2026-04-29T14:15:40.9715739-03:00'', CAST(0 AS bit))');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Versao', N'CaminhoDiretorio', N'DataImplantacao', N'Obsoleta') AND [object_id] = OBJECT_ID(N'[dbo].[VersaoApp]'))
        SET IDENTITY_INSERT [dbo].[VersaoApp] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    CREATE INDEX [IX_ADS_tRevalidacao_UsuarioModelUsuarioID] ON [dbo].[ADS_tRevalidacao] ([UsuarioModelUsuarioID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    CREATE INDEX [IX_ADS_tRevalidacao_UsuarioModelUsuarioID1] ON [dbo].[ADS_tRevalidacao] ([UsuarioModelUsuarioID1]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [dbo].[__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260429171541_tabela inicial'
)
BEGIN
    INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260429171541_tabela inicial', N'8.0.22');
END;
GO

COMMIT;
GO

