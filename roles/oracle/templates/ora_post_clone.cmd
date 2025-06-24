startup mount pfile='{{ oracle_home }}/dbs/init{{ clone_sid }}.ora';
alter database noarchivelog;
alter database open resetlogs;
create spfile from pfile='{{ oracle_home }}/dbs/init{{ clone_sid }}.ora';
shutdown immediate;
startup;
alter pluggable database all open;
alter pluggable database all save state;
exit;
