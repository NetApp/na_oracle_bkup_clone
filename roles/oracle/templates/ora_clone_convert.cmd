startup nomount pfile='/home/oracle/init{{oracle_sid}}.ora';
set dbid = {{ db_id }};
restore controlfile from autobackup;
restore spfile to pfile '$ORACLE_HOME/dbs/init{{clone_sid}}.ora' from autobackup;
alter database mount;
switch database to copy;
exit;
