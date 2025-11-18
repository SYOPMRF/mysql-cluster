-- Habilitar el plugin
INSTALL PLUGIN group_replication SONAME 'group_replication.so';

-- Configurar usuario para Group Replication recovery
SET SQL_LOG_BIN=0;
CREATE USER IF NOT EXISTS 'repl_clone'@'%' IDENTIFIED BY 'clone123';
GRANT BACKUP_ADMIN, CLONE_ADMIN, REPLICATION SLAVE ON *.* TO 'repl_clone'@'%';
SET SQL_LOG_BIN=1;

-- Iniciar Group Replication en bootstrap (solo para mysql1)
-- mysql1 detectará si es primer nodo
-- mysql2 lo hará sin bootstrap
