whenever sqlerror exit SQL.SQLCODE
shutdown abort;
startup mount exclusive restrict;
drop database;
exit;

