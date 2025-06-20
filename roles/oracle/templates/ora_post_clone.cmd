startup mount pfile='{{ oracle_home }}/dbs/init{{ clone_sid }}.ora';
alter database flashback off;
alter database noarchivelog;
alter database open resetlogs;
create spfile from pfile='{{ oracle_home }}/dbs/init{{ clone_sid }}.ora';
shutdown immediate;
startup;
alter pluggable database all open;
alter pluggable database all save state;
set pagesize 0
set head off
set feed off
set echo off
set verify off
spool {{ tmp_dir }}/drop_standby_log.sql
select unique 'alter database drop logfile group '||group#||';' from v$logfile where type='STANDBY';
spool off
@{{ tmp_dir }}/drop_standby_log.sql
exit;
