whenever sqlerror exit SQL.SQLCODE
shutdown immediate;
startup mount;
alter database recover managed standby database disconnect from session;
exit;

