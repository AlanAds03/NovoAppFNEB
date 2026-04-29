IF OBJECT_ID(N'[homolog].[__EFMigrationsHistoryHomolog]') IS NULL
BEGIN
    IF SCHEMA_ID(N'homolog') IS NULL EXEC(N'CREATE SCHEMA [homolog];');
    CREATE TABLE [homolog].[__EFMigrationsHistoryHomolog] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistoryHomolog] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF SCHEMA_ID(N'homolog') IS NULL EXEC(N'CREATE SCHEMA [homolog];');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Configuracao] (
        [ConfiguracaoID] int NOT NULL IDENTITY,
        [CaminhoGeracaoArquivo] nvarchar(max) NOT NULL,
        [ValorPercentual] decimal(18,2) NOT NULL,
        [UsuarioAlteracao] nvarchar(max) NOT NULL,
        [DataAlteracao] datetime2 NOT NULL,
        CONSTRAINT [PK_Configuracao] PRIMARY KEY ([ConfiguracaoID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[EtapaProcesso] (
        [EtapaProcessoID] int NOT NULL,
        [DescricaoEtapa] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        CONSTRAINT [PK_EtapaProcesso] PRIMARY KEY ([EtapaProcessoID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Log] (
        [Id] int NOT NULL IDENTITY,
        [Descricao] nvarchar(max) NULL,
        [DataCriacao] datetime2 NULL,
        [UsuarioId] int NOT NULL,
        [ProcessoGuid] nvarchar(max) NULL,
        CONSTRAINT [PK_Log] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[PgitProcessamento] (
        [PgitId] int NOT NULL IDENTITY,
        [Etapa] int NOT NULL,
        [Descricao] nvarchar(max) NULL,
        [NomeConvenio] nvarchar(max) NULL,
        [Uf] nvarchar(max) NULL,
        [NumeroConvenio] int NULL,
        [AgNeg] int NULL,
        [Agencia] int NULL,
        [Razao] int NULL,
        [Conta] int NULL,
        [UsuarioInclusao] nvarchar(max) NULL,
        [Contrato] int NULL,
        [GuidProcessamento] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NULL,
        [DataAlteracao] datetime2 NULL,
        CONSTRAINT [PK_PgitProcessamento] PRIMARY KEY ([PgitId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[SubProduto] (
        [SubProdutoId] int NOT NULL IDENTITY,
        [CodigoSubProduto] int NOT NULL,
        CONSTRAINT [PK_SubProduto] PRIMARY KEY ([SubProdutoId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Usuario] (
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
        CONSTRAINT [PK_Usuario] PRIMARY KEY ([UsuarioID]),
        CONSTRAINT [FK_Usuario_Usuario_SupervisorID] FOREIGN KEY ([SupervisorID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Usuario_Usuario_SupervisorTemporarioID] FOREIGN KEY ([SupervisorTemporarioID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE NO ACTION
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[VersaoApp] (
        [Versao] nvarchar(450) NOT NULL,
        [DataImplantacao] datetime2 NULL,
        [CaminhoDiretorio] nvarchar(max) NULL,
        [Obsoleta] bit NOT NULL,
        CONSTRAINT [PK_VersaoApp] PRIMARY KEY ([Versao])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Multipag] (
        [MultipagModelID] int NOT NULL IDENTITY,
        [DataCriacao] datetime2 NOT NULL,
        [UsuarioID] int NOT NULL,
        [Descricao] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Multipag] PRIMARY KEY ([MultipagModelID]),
        CONSTRAINT [FK_Multipag_Usuario_UsuarioID] FOREIGN KEY ([UsuarioID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Processamento] (
        [ProcessamentoID] int NOT NULL IDENTITY,
        [Debito] decimal(18,2) NULL,
        [Valor] decimal(18,2) NOT NULL,
        [NomeCliente] nvarchar(max) NOT NULL,
        [DataVencimento] datetime2 NOT NULL,
        [Codigo] decimal(18,2) NULL,
        [Contrato] nvarchar(max) NULL,
        [Parcela] int NULL,
        [Cpf] nvarchar(max) NOT NULL,
        [Ctrl] nvarchar(max) NOT NULL,
        [Agencia] int NOT NULL,
        [Conta] int NOT NULL,
        [Matricula] nvarchar(max) NULL,
        [DescricaoProcesso] nvarchar(max) NOT NULL,
        [CpfCompleto] nvarchar(max) NOT NULL,
        [DigitoConta] nvarchar(max) NULL,
        [Resumo] int NOT NULL,
        [ContaDebito] int NOT NULL,
        [ProcessoGuid] nvarchar(max) NULL,
        [DataBloqueio] datetime2 NULL,
        [Razao] int NULL,
        [Convenio] int NOT NULL,
        [AgenciaPosTrag] int NOT NULL,
        [ContaPosTrag] int NOT NULL,
        [MotivoPendenciaUsuario] nvarchar(max) NULL,
        [DataAprovacaoReprovacaoAnalista] datetime2 NULL,
        [DataInclusaoRegistro] datetime2 NOT NULL,
        [AprovadoSupervisor] bit NULL,
        [ReprovadoSupervisor] bit NULL,
        [DataUltimaAlteracao] datetime2 NULL,
        [EtapaProcessoID] int NOT NULL,
        [FormaPagamentoID] int NOT NULL,
        [UsuarioID] int NOT NULL,
        [ContratoLocalizadoEmpf] bit NOT NULL,
        CONSTRAINT [PK_Processamento] PRIMARY KEY ([ProcessamentoID]),
        CONSTRAINT [FK_Processamento_EtapaProcesso_EtapaProcessoID] FOREIGN KEY ([EtapaProcessoID]) REFERENCES [homolog].[EtapaProcesso] ([EtapaProcessoID]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Processamento_Usuario_UsuarioID] FOREIGN KEY ([UsuarioID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[Contas] (
        [ProcessamentoContasID] int NOT NULL IDENTITY,
        [ProcessamentoID] int NOT NULL,
        [Agencia] nvarchar(max) NOT NULL,
        [Conta] nvarchar(max) NOT NULL,
        [ValidacaoTrag] bit NOT NULL,
        [ValidacaoYmat] bit NOT NULL,
        CONSTRAINT [PK_Contas] PRIMARY KEY ([ProcessamentoContasID]),
        CONSTRAINT [FK_Processamento_ProcessamentoContas] FOREIGN KEY ([ProcessamentoID]) REFERENCES [homolog].[Processamento] ([ProcessamentoID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[DetalheMultipag] (
        [DetalheMultipagModelID] int NOT NULL IDENTITY,
        [MultipagID] int NOT NULL,
        [EtapaDetalheMultipagID] int NOT NULL,
        [ProcessamentoID] int NOT NULL,
        [FormaPagamentoID] int NOT NULL,
        [Valor] decimal(18,2) NOT NULL,
        [Descricao] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        [DataAlteracao] datetime2 NOT NULL,
        CONSTRAINT [PK_DetalheMultipag] PRIMARY KEY ([DetalheMultipagModelID]),
        CONSTRAINT [FK_DetalheMultipag_Multipag_MultipagID] FOREIGN KEY ([MultipagID]) REFERENCES [homolog].[Multipag] ([MultipagModelID]) ON DELETE CASCADE,
        CONSTRAINT [FK_DetalheMultipag_Processamento_ProcessamentoID] FOREIGN KEY ([ProcessamentoID]) REFERENCES [homolog].[Processamento] ([ProcessamentoID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[EtapaProcessoHistorico] (
        [EtapaProcessoHistoricoID] int NOT NULL IDENTITY,
        [EtapaProcessoID] int NOT NULL,
        [DescricaoEtapa] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        [ProcessamentoID] int NOT NULL,
        CONSTRAINT [PK_EtapaProcessoHistorico] PRIMARY KEY ([EtapaProcessoHistoricoID]),
        CONSTRAINT [FK_EtapaProcessoHistorico_EtapaProcesso_EtapaProcessoID] FOREIGN KEY ([EtapaProcessoID]) REFERENCES [homolog].[EtapaProcesso] ([EtapaProcessoID]) ON DELETE CASCADE,
        CONSTRAINT [FK_EtapaProcessoHistorico_Processamento_ProcessamentoID] FOREIGN KEY ([ProcessamentoID]) REFERENCES [homolog].[Processamento] ([ProcessamentoID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[EvidenciaEmpf] (
        [EvidenciaEmpfID] int NOT NULL IDENTITY,
        [ProcessamentoID] int NOT NULL,
        [Descricao] nvarchar(max) NOT NULL,
        [Evidencia] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        [UsuarioID] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_EvidenciaEmpf] PRIMARY KEY ([EvidenciaEmpfID]),
        CONSTRAINT [FK_Processamento_EvidenciaEmpf] FOREIGN KEY ([ProcessamentoID]) REFERENCES [homolog].[Processamento] ([ProcessamentoID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE TABLE [homolog].[ProcessamentoContratosEmpf] (
        [ProcessamentoContratosEmpfID] int NOT NULL IDENTITY,
        [ProcessamentoID] int NOT NULL,
        [Sequencia] int NOT NULL,
        [Agencia] int NOT NULL,
        [Conta] int NOT NULL,
        [Produto] int NOT NULL,
        [Familia] int NOT NULL,
        [Contrato] nvarchar(max) NOT NULL,
        [DataCelebracao] datetime2 NOT NULL,
        [CodigoSubProduto] int NULL,
        [SaldoDevedorAtual] decimal(18,2) NOT NULL,
        [ValorParcela] decimal(18,2) NOT NULL,
        [ContratoValidado] bit NOT NULL,
        [DescricaoErro] nvarchar(max) NULL,
        [ContratoValido] bit NOT NULL,
        [ContratoMae] nvarchar(max) NULL,
        [AgenciaContratoMaeValidado] bit NOT NULL,
        [AgenciaConvenio] int NULL,
        [ContaConvenio] int NULL,
        CONSTRAINT [PK_ProcessamentoContratosEmpf] PRIMARY KEY ([ProcessamentoContratosEmpfID]),
        CONSTRAINT [FK_Processamento_ProcessamentoContratosEmpf] FOREIGN KEY ([ProcessamentoID]) REFERENCES [homolog].[Processamento] ([ProcessamentoID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'EtapaProcessoID', N'DataInclusao', N'DescricaoEtapa') AND [object_id] = OBJECT_ID(N'[homolog].[EtapaProcesso]'))
        SET IDENTITY_INSERT [homolog].[EtapaProcesso] ON;
    EXEC(N'INSERT INTO [homolog].[EtapaProcesso] ([EtapaProcessoID], [DataInclusao], [DescricaoEtapa])
    VALUES (1, ''2026-04-21T22:22:41.5214750+00:00'', N''Pronto para validação (CLIE) ''),
    (2, ''2026-04-21T22:22:41.5214764+00:00'', N''Validação TRAG''),
    (3, ''2026-04-21T22:22:41.5214766+00:00'', N''Validação YMAT''),
    (4, ''2026-04-21T22:22:41.5214766+00:00'', N''Validação EMPF''),
    (5, ''2026-04-21T22:22:41.5214767+00:00'', N''Com Erro''),
    (6, ''2026-04-21T22:22:41.5214768+00:00'', N''Aguardando aprovação analista''),
    (7, ''2026-04-21T22:22:41.5214769+00:00'', N''Reprovado pelo analista''),
    (8, ''2026-04-21T22:22:41.5214770+00:00'', N''Pronto para pagamento Multipag''),
    (9, ''2026-04-21T22:22:41.5214771+00:00'', N''Aguardando retorno multipag''),
    (10, ''2026-04-21T22:22:41.5214772+00:00'', N''Inconsistência Pagamento''),
    (11, ''2026-04-21T22:22:41.5214773+00:00'', N''Pagamento realizado com sucesso''),
    (12, ''2026-04-21T22:22:41.5214774+00:00'', N''Inclusão da Reversão''),
    (13, ''2026-04-21T22:22:41.5214775+00:00'', N''Excluído''),
    (14, ''2026-04-21T22:22:41.5214776+00:00'', N''Excluído antes do pagamento'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'EtapaProcessoID', N'DataInclusao', N'DescricaoEtapa') AND [object_id] = OBJECT_ID(N'[homolog].[EtapaProcesso]'))
        SET IDENTITY_INSERT [homolog].[EtapaProcesso] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'SubProdutoId', N'CodigoSubProduto') AND [object_id] = OBJECT_ID(N'[homolog].[SubProduto]'))
        SET IDENTITY_INSERT [homolog].[SubProduto] ON;
    EXEC(N'INSERT INTO [homolog].[SubProduto] ([SubProdutoId], [CodigoSubProduto])
    VALUES (1, 109),
    (2, 239),
    (3, 245),
    (4, 543),
    (5, 544),
    (6, 50),
    (7, 56),
    (8, 57),
    (9, 58),
    (10, 59),
    (11, 63),
    (12, 88),
    (13, 92),
    (14, 112),
    (15, 128),
    (16, 129),
    (17, 142),
    (18, 144),
    (19, 145),
    (20, 146),
    (21, 151),
    (22, 161),
    (23, 237),
    (24, 238),
    (25, 240),
    (26, 246),
    (27, 243),
    (28, 244),
    (29, 250),
    (30, 252),
    (31, 251),
    (32, 256),
    (33, 257),
    (34, 258),
    (35, 259),
    (36, 286),
    (37, 472),
    (38, 473),
    (39, 474),
    (40, 475),
    (41, 476),
    (42, 477);
    INSERT INTO [homolog].[SubProduto] ([SubProdutoId], [CodigoSubProduto])
    VALUES (43, 478),
    (44, 479)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'SubProdutoId', N'CodigoSubProduto') AND [object_id] = OBJECT_ID(N'[homolog].[SubProduto]'))
        SET IDENTITY_INSERT [homolog].[SubProduto] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'UsuarioID', N'DataAlteracao', N'DataCadastro', N'Email', N'Login', N'NomeCompleto', N'Perfil', N'SupervisorID', N'SupervisorTemporarioID', N'UsuarioAtivo') AND [object_id] = OBJECT_ID(N'[homolog].[Usuario]'))
        SET IDENTITY_INSERT [homolog].[Usuario] ON;
    EXEC(N'INSERT INTO [homolog].[Usuario] ([UsuarioID], [DataAlteracao], [DataCadastro], [Email], [Login], [NomeCompleto], [Perfil], [SupervisorID], [SupervisorTemporarioID], [UsuarioAtivo])
    VALUES (1, ''0001-01-01T00:00:00.0000000'', ''2026-04-21T22:22:41.5304558+00:00'', N''alan.a.lima@bradesco.com.br'', N''m581351'', N''Alan Aragao Lima'', N''Admin'', NULL, NULL, CAST(1 AS bit))');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'UsuarioID', N'DataAlteracao', N'DataCadastro', N'Email', N'Login', N'NomeCompleto', N'Perfil', N'SupervisorID', N'SupervisorTemporarioID', N'UsuarioAtivo') AND [object_id] = OBJECT_ID(N'[homolog].[Usuario]'))
        SET IDENTITY_INSERT [homolog].[Usuario] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Versao', N'CaminhoDiretorio', N'DataImplantacao', N'Obsoleta') AND [object_id] = OBJECT_ID(N'[homolog].[VersaoApp]'))
        SET IDENTITY_INSERT [homolog].[VersaoApp] ON;
    EXEC(N'INSERT INTO [homolog].[VersaoApp] ([Versao], [CaminhoDiretorio], [DataImplantacao], [Obsoleta])
    VALUES (N''1.0.5.3'', N'''', ''2026-04-21T22:22:41.5307705+00:00'', CAST(0 AS bit))');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Versao', N'CaminhoDiretorio', N'DataImplantacao', N'Obsoleta') AND [object_id] = OBJECT_ID(N'[homolog].[VersaoApp]'))
        SET IDENTITY_INSERT [homolog].[VersaoApp] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'ProcessamentoID', N'Agencia', N'AgenciaPosTrag', N'AprovadoSupervisor', N'Codigo', N'Conta', N'ContaDebito', N'ContaPosTrag', N'Contrato', N'ContratoLocalizadoEmpf', N'Convenio', N'Cpf', N'CpfCompleto', N'Ctrl', N'DataAprovacaoReprovacaoAnalista', N'DataBloqueio', N'DataInclusaoRegistro', N'DataUltimaAlteracao', N'DataVencimento', N'Debito', N'DescricaoProcesso', N'DigitoConta', N'EtapaProcessoID', N'FormaPagamentoID', N'Matricula', N'MotivoPendenciaUsuario', N'NomeCliente', N'Parcela', N'ProcessoGuid', N'Razao', N'ReprovadoSupervisor', N'Resumo', N'UsuarioID', N'Valor') AND [object_id] = OBJECT_ID(N'[homolog].[Processamento]'))
        SET IDENTITY_INSERT [homolog].[Processamento] ON;
    EXEC(N'INSERT INTO [homolog].[Processamento] ([ProcessamentoID], [Agencia], [AgenciaPosTrag], [AprovadoSupervisor], [Codigo], [Conta], [ContaDebito], [ContaPosTrag], [Contrato], [ContratoLocalizadoEmpf], [Convenio], [Cpf], [CpfCompleto], [Ctrl], [DataAprovacaoReprovacaoAnalista], [DataBloqueio], [DataInclusaoRegistro], [DataUltimaAlteracao], [DataVencimento], [Debito], [DescricaoProcesso], [DigitoConta], [EtapaProcessoID], [FormaPagamentoID], [Matricula], [MotivoPendenciaUsuario], [NomeCliente], [Parcela], [ProcessoGuid], [Razao], [ReprovadoSupervisor], [Resumo], [UsuarioID], [Valor])
    VALUES (1, 1234, 0, NULL, NULL, 5678978, 555, 0, N''1234'', CAST(0 AS bit), 0, N''12345878'', N''1234587854'', N''54'', NULL, NULL, ''2026-04-21T22:22:41.5254337+00:00'', NULL, ''2020-01-10T00:00:00.0000000'', NULL, N''Aguardando a validação'', NULL, 1, 0, NULL, NULL, N''Joaquim'', 5, NULL, 4130, NULL, 445588, 1, 50.25)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'ProcessamentoID', N'Agencia', N'AgenciaPosTrag', N'AprovadoSupervisor', N'Codigo', N'Conta', N'ContaDebito', N'ContaPosTrag', N'Contrato', N'ContratoLocalizadoEmpf', N'Convenio', N'Cpf', N'CpfCompleto', N'Ctrl', N'DataAprovacaoReprovacaoAnalista', N'DataBloqueio', N'DataInclusaoRegistro', N'DataUltimaAlteracao', N'DataVencimento', N'Debito', N'DescricaoProcesso', N'DigitoConta', N'EtapaProcessoID', N'FormaPagamentoID', N'Matricula', N'MotivoPendenciaUsuario', N'NomeCliente', N'Parcela', N'ProcessoGuid', N'Razao', N'ReprovadoSupervisor', N'Resumo', N'UsuarioID', N'Valor') AND [object_id] = OBJECT_ID(N'[homolog].[Processamento]'))
        SET IDENTITY_INSERT [homolog].[Processamento] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Contas_ProcessamentoID] ON [homolog].[Contas] ([ProcessamentoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_DetalheMultipag_MultipagID] ON [homolog].[DetalheMultipag] ([MultipagID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE UNIQUE INDEX [IX_DetalheMultipag_ProcessamentoID] ON [homolog].[DetalheMultipag] ([ProcessamentoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_EtapaProcessoHistorico_EtapaProcessoID] ON [homolog].[EtapaProcessoHistorico] ([EtapaProcessoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_EtapaProcessoHistorico_ProcessamentoID] ON [homolog].[EtapaProcessoHistorico] ([ProcessamentoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_EvidenciaEmpf_ProcessamentoID] ON [homolog].[EvidenciaEmpf] ([ProcessamentoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Multipag_UsuarioID] ON [homolog].[Multipag] ([UsuarioID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Processamento_EtapaProcessoID] ON [homolog].[Processamento] ([EtapaProcessoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Processamento_UsuarioID] ON [homolog].[Processamento] ([UsuarioID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_ProcessamentoContratosEmpf_ProcessamentoID] ON [homolog].[ProcessamentoContratosEmpf] ([ProcessamentoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Usuario_SupervisorID] ON [homolog].[Usuario] ([SupervisorID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    CREATE INDEX [IX_Usuario_SupervisorTemporarioID] ON [homolog].[Usuario] ([SupervisorTemporarioID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260422012243_inicio'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260422012243_inicio', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    ALTER TABLE [homolog].[Processamento] ADD [DataLiberacaoPagamento] datetime2 NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814408+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814424+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814425+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814426+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814427+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814428+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814429+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814430+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814431+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814432+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814433+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814433+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814434+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T00:25:53.0814435+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-23T00:25:53.0849571+00:00'', [DataLiberacaoPagamento] = NULL
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-23T00:25:53.0894171+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260423032553_Novo_CAmpo_Data_Pagamento_Liberacao', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    CREATE TABLE [homolog].[Cnpj] (
        [CnpjID] int NOT NULL IDENTITY,
        [Empresa] nvarchar(max) NOT NULL,
        [Produto] nvarchar(max) NOT NULL,
        [Convenio] nvarchar(max) NOT NULL,
        [SubProdutoConvenio] nvarchar(max) NOT NULL,
        [NomeConvenio] nvarchar(max) NOT NULL,
        [AgenciaConvenio] nvarchar(max) NOT NULL,
        [ContaConvenio] nvarchar(max) NOT NULL,
        [AgenDebitoConvenio] nvarchar(max) NOT NULL,
        [ContaDebitoConvenio] nvarchar(max) NOT NULL,
        [Cnpj] nvarchar(max) NOT NULL,
        [Filial] nvarchar(max) NOT NULL,
        [Controle] nvarchar(max) NOT NULL,
        [AgenNegociadoraConvenio] nvarchar(max) NOT NULL,
        [DataCelebracaoConvenio] nvarchar(max) NOT NULL,
        [DataInclusaoConvenio] nvarchar(max) NOT NULL,
        [ValorLimite] nvarchar(max) NOT NULL,
        [ValorLimiteUtilizado] nvarchar(max) NOT NULL,
        [DataUltimaAtualizacao] nvarchar(max) NOT NULL,
        [Garantias] nvarchar(max) NOT NULL,
        [NumeroConsultaCone] nvarchar(max) NOT NULL,
        [ValorMaximoInternet] nvarchar(max) NOT NULL,
        [SituacaoConvenio] nvarchar(max) NOT NULL,
        [QuantidadeCondicoes] nvarchar(max) NOT NULL,
        [CondicoesParaContratosFinanceiros] nvarchar(max) NOT NULL,
        [CodigoGrupo] nvarchar(max) NOT NULL,
        [TipoEnvio] nvarchar(max) NOT NULL,
        [TipoRetorno] nvarchar(max) NOT NULL,
        [CalculoMatricula] nvarchar(max) NOT NULL,
        [PossuiOrgao] nvarchar(max) NOT NULL,
        [QuantMaximaOperacoesPorTomador] nvarchar(max) NOT NULL,
        [AverbaçãoEletronica] nvarchar(max) NOT NULL,
        [CompVerbaRecisoria] nvarchar(max) NOT NULL,
        [Consignataria] nvarchar(max) NOT NULL,
        [TipoEmpresa] nvarchar(max) NOT NULL,
        [MeioAverbacaoEletronica] nvarchar(max) NOT NULL,
        [ValidaMargem] nvarchar(max) NOT NULL,
        [ExigeSenha] nvarchar(max) NOT NULL,
        [ValidacaoMatricula] nvarchar(max) NOT NULL,
        [EmailEmpresa] nvarchar(max) NOT NULL,
        [QuantOperacoesVinculadas] nvarchar(max) NOT NULL,
        [MotivoBloqueioConvenio] nvarchar(max) NOT NULL,
        [CodFuncRespBloqueioConvenio] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Cnpj] PRIMARY KEY ([CnpjID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215687+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215698+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215699+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215700+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215702+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215703+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215704+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215705+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215705+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215706+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215707+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215708+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215709+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T20:49:19.8215710+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-23T20:49:19.8265906+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-23T20:49:19.8316000+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-23T20:49:19.8320354+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260423234920_CriacaoTabelaCnpj'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260423234920_CriacaoTabelaCnpj', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    CREATE TABLE [homolog].[CnpjImportacaoControle] (
        [CnpjImportacaoControleID] int NOT NULL IDENTITY,
        [DataImportacao] datetime2 NOT NULL,
        [NomeArquivo] nvarchar(500) NOT NULL,
        [TotalRegistros] int NOT NULL,
        [RegistrosImportados] int NOT NULL,
        [RegistrosComErro] int NOT NULL,
        [UsuarioImportacao] nvarchar(100) NOT NULL,
        [DataCriacao] datetime2 NOT NULL,
        CONSTRAINT [PK_CnpjImportacaoControle] PRIMARY KEY ([CnpjImportacaoControleID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5893998+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894014+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894015+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894016+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894017+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894027+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894028+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894029+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894030+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894031+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894032+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894033+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894034+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T21:00:47.5894034+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-23T21:00:47.5941097+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-23T21:00:47.5984992+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-23T21:00:47.5989133+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424000048_CriacaoTabelaCnpjImportacaoControle'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424000048_CriacaoTabelaCnpjImportacaoControle', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    ALTER TABLE [homolog].[Multipag] ADD [ArquivoGerado] varbinary(max) NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    ALTER TABLE [homolog].[Multipag] ADD [NomeArquivo] nvarchar(500) NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    CREATE TABLE [homolog].[UsuarioTemporarios] (
        [UsuarioTemporarioID] int NOT NULL IDENTITY,
        [UsuarioPrincipalID] int NOT NULL,
        [UsuarioSubstitutoID] int NOT NULL,
        [DataInicio] datetime2 NOT NULL,
        [DataFim] datetime2 NOT NULL,
        CONSTRAINT [PK_UsuarioTemporarios] PRIMARY KEY ([UsuarioTemporarioID]),
        CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioPrincipalID] FOREIGN KEY ([UsuarioPrincipalID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE CASCADE,
        CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioSubstitutoID] FOREIGN KEY ([UsuarioSubstitutoID]) REFERENCES [homolog].[Usuario] ([UsuarioID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891323+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891339+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891340+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891341+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891342+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891343+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891344+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891345+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891346+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891347+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891348+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891348+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891349+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-23T22:29:46.7891350+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-23T22:29:46.7936406+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-23T22:29:46.7985068+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-23T22:29:46.7989198+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    CREATE INDEX [IX_UsuarioTemporarios_UsuarioPrincipalID] ON [homolog].[UsuarioTemporarios] ([UsuarioPrincipalID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    CREATE INDEX [IX_UsuarioTemporarios_UsuarioSubstitutoID] ON [homolog].[UsuarioTemporarios] ([UsuarioSubstitutoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424012947_AddArquivoGeradoToMultipag'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424012947_AddArquivoGeradoToMultipag', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    ALTER TABLE [homolog].[UsuarioTemporarios] DROP CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioPrincipalID];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    ALTER TABLE [homolog].[UsuarioTemporarios] DROP CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioSubstitutoID];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    CREATE TABLE [homolog].[ProcessamentoCnpj] (
        [ProcessamentoCnpjID] int NOT NULL IDENTITY,
        [EtapaProcessoID] int NOT NULL,
        [DescricaoProcesso] nvarchar(500) NOT NULL,
        [UsuarioID] int NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        [ContaDebito] int NOT NULL,
        [Banco] nvarchar(10) NOT NULL,
        [Agencia] nvarchar(20) NOT NULL,
        [Conta] nvarchar(20) NOT NULL,
        [Cnpj] nvarchar(20) NOT NULL,
        [Valor] decimal(18,2) NOT NULL,
        [Convenio] nvarchar(20) NOT NULL,
        [AprovadoSupervisor] bit NULL,
        [ReprovadoSupervisor] bit NULL,
        [DataAprovacaoReprovacao] datetime2 NULL,
        [DataUltimaAlteracao] datetime2 NULL,
        [MultipagModelID] int NULL,
        CONSTRAINT [PK_ProcessamentoCnpj] PRIMARY KEY ([ProcessamentoCnpjID]),
        CONSTRAINT [FK_ProcessamentoCnpj_EtapaProcesso_EtapaProcessoID] FOREIGN KEY ([EtapaProcessoID]) REFERENCES [homolog].[EtapaProcesso] ([EtapaProcessoID]) ON DELETE CASCADE,
        CONSTRAINT [FK_ProcessamentoCnpj_Multipag_MultipagModelID] FOREIGN KEY ([MultipagModelID]) REFERENCES [homolog].[Multipag] ([MultipagModelID]),
        CONSTRAINT [FK_ProcessamentoCnpj_Usuario_UsuarioID] FOREIGN KEY ([UsuarioID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013261+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013272+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013273+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013274+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013275+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013276+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013277+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013278+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013279+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013280+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013281+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013282+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013283+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T05:09:09.8013283+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-24T05:09:09.8055515+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-24T05:09:09.8095845+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-24T05:09:09.8098545+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    CREATE INDEX [IX_ProcessamentoCnpj_EtapaProcessoID] ON [homolog].[ProcessamentoCnpj] ([EtapaProcessoID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    CREATE INDEX [IX_ProcessamentoCnpj_MultipagModelID] ON [homolog].[ProcessamentoCnpj] ([MultipagModelID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    CREATE INDEX [IX_ProcessamentoCnpj_UsuarioID] ON [homolog].[ProcessamentoCnpj] ([UsuarioID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    ALTER TABLE [homolog].[UsuarioTemporarios] ADD CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioPrincipalID] FOREIGN KEY ([UsuarioPrincipalID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE NO ACTION;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    ALTER TABLE [homolog].[UsuarioTemporarios] ADD CONSTRAINT [FK_UsuarioTemporarios_Usuario_UsuarioSubstitutoID] FOREIGN KEY ([UsuarioSubstitutoID]) REFERENCES [homolog].[Usuario] ([UsuarioID]) ON DELETE NO ACTION;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424050910_Novo_tabela_processamentocnpj'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424050910_Novo_tabela_processamentocnpj', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    ALTER TABLE [homolog].[ProcessamentoCnpj] DROP CONSTRAINT [FK_ProcessamentoCnpj_EtapaProcesso_EtapaProcessoID];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    DROP INDEX [IX_ProcessamentoCnpj_EtapaProcessoID] ON [homolog].[ProcessamentoCnpj];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612451+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612460+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612461+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612462+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612463+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612464+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612465+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612466+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612467+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612468+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612469+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612470+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612471+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:24:14.7612471+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-24T07:24:14.7657638+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-24T07:24:14.7702010+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-24T07:24:14.7704860+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072415_Nomearquivo_Multipag'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424072415_Nomearquivo_Multipag', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313382+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313399+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313401+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313402+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313403+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313403+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313404+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313405+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313406+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313407+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313408+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313409+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313410+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:26:46.6313412+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-24T07:26:46.6372070+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-24T07:26:46.6427633+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-24T07:26:46.6431779+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424072648_Nomearquivo_Multipag_2'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424072648_Nomearquivo_Multipag_2', N'8.0.22');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    CREATE TABLE [homolog].[DetalheMultipagCnpj] (
        [DetalheMultipagCnpjModelID] int NOT NULL IDENTITY,
        [MultipagID] int NOT NULL,
        [EtapaDetalheMultipagID] int NOT NULL,
        [ProcessamentoCnpjID] int NOT NULL,
        [FormaPagamentoID] int NOT NULL,
        [Valor] decimal(18,2) NOT NULL,
        [Descricao] nvarchar(max) NOT NULL,
        [DataInclusao] datetime2 NOT NULL,
        [DataAlteracao] datetime2 NOT NULL,
        CONSTRAINT [PK_DetalheMultipagCnpj] PRIMARY KEY ([DetalheMultipagCnpjModelID]),
        CONSTRAINT [FK_DetalheMultipagCnpj_Multipag_MultipagID] FOREIGN KEY ([MultipagID]) REFERENCES [homolog].[Multipag] ([MultipagModelID]) ON DELETE CASCADE,
        CONSTRAINT [FK_DetalheMultipagCnpj_ProcessamentoCnpj_ProcessamentoCnpjID] FOREIGN KEY ([ProcessamentoCnpjID]) REFERENCES [homolog].[ProcessamentoCnpj] ([ProcessamentoCnpjID])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366399+00:00''
    WHERE [EtapaProcessoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366409+00:00''
    WHERE [EtapaProcessoID] = 2;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366410+00:00''
    WHERE [EtapaProcessoID] = 3;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366411+00:00''
    WHERE [EtapaProcessoID] = 4;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366412+00:00''
    WHERE [EtapaProcessoID] = 5;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366413+00:00''
    WHERE [EtapaProcessoID] = 6;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366414+00:00''
    WHERE [EtapaProcessoID] = 7;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366415+00:00''
    WHERE [EtapaProcessoID] = 8;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366416+00:00''
    WHERE [EtapaProcessoID] = 9;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366417+00:00''
    WHERE [EtapaProcessoID] = 10;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366418+00:00''
    WHERE [EtapaProcessoID] = 11;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366419+00:00''
    WHERE [EtapaProcessoID] = 12;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366419+00:00''
    WHERE [EtapaProcessoID] = 13;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[EtapaProcesso] SET [DataInclusao] = ''2026-04-24T07:36:38.5366420+00:00''
    WHERE [EtapaProcessoID] = 14;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Processamento] SET [DataInclusaoRegistro] = ''2026-04-24T07:36:38.5406540+00:00''
    WHERE [ProcessamentoID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[Usuario] SET [DataCadastro] = ''2026-04-24T07:36:38.5445206+00:00''
    WHERE [UsuarioID] = 1;
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    EXEC(N'UPDATE [homolog].[VersaoApp] SET [DataImplantacao] = ''2026-04-24T07:36:38.5447887+00:00''
    WHERE [Versao] = N''1.0.5.3'';
    SELECT @@ROWCOUNT');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    CREATE INDEX [IX_DetalheMultipagCnpj_MultipagID] ON [homolog].[DetalheMultipagCnpj] ([MultipagID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    CREATE UNIQUE INDEX [IX_DetalheMultipagCnpj_ProcessamentoCnpjID] ON [homolog].[DetalheMultipagCnpj] ([ProcessamentoCnpjID]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [homolog].[__EFMigrationsHistoryHomolog]
    WHERE [MigrationId] = N'20260424073639_Nome_DetalheMultipagCnpj'
)
BEGIN
    INSERT INTO [homolog].[__EFMigrationsHistoryHomolog] ([MigrationId], [ProductVersion])
    VALUES (N'20260424073639_Nome_DetalheMultipagCnpj', N'8.0.22');
END;
GO

COMMIT;
GO

