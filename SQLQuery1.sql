USE Modelo_Detectives;
GO

EXECUTE AS USER = 'UsuarioConsulta';
GO

-- Esto debe funcionar
SELECT TOP 5 * FROM dbo.vClientes_Publico;
GO

-- Esto debe fallar (si ya negaste permisos)
SELECT TOP 5 * FROM dbo.Clientes;
GO

REVERT;
GO