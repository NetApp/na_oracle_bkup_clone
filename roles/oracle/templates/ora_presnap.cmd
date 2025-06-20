whenever sqlerror exit SQL.SQLCODE
alter database recover managed standby database cancel;
alter database open read only;
exit;

