USE master;
GO

CREATE OR ALTER PROCEDURE dbo.sp_Backup_BD_Seguro
    @NombreBD SYSNAME
AS
BEGIN
    SET NOCOUNT ON;

    -- Verificar si la base de datos existe
    IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = @NombreBD)
    BEGIN
        RAISERROR('La base de datos no existe.',16,1);
        RETURN;
    END

    DECLARE @Ruta NVARCHAR(500);
    DECLARE @SQL NVARCHAR(MAX);
    DECLARE @Fecha NVARCHAR(20);

    SET @Fecha = FORMAT(GETDATE(), 'yyyyMMdd_HHmmss');
    SET @Ruta = N'C:\Backups\' + @NombreBD + N'_' + @Fecha + N'.bak';

    SET @SQL = N'BACKUP DATABASE [' + @NombreBD + N']
                 TO DISK = N''' + @Ruta + N'''
                 WITH INIT, FORMAT';

    BEGIN TRY
        EXEC sp_executesql @SQL;
        PRINT 'Backup realizado correctamente.';
    END TRY
    BEGIN CATCH
        PRINT 'Error durante el backup: ' + ERROR_MESSAGE();
    END CATCH
END
GO