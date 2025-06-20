whenever sqlerror exit SQL.SQLCODE
shutdown immediate;
startup mount;
alter database recover managed standby database using current logfile disconnect;
exit;

