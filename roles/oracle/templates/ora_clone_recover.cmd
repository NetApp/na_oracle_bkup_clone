#/usr/bin/sh
# Description: Run Oracle recovery on cloned backup volume with database image copy.
# The script renames the current online log files path to the cloned volume and retrieves the last scn from controlfile,
# then runs DB recovery, finally opens the DB with resetlogs. 


export ORACLE_SID={{ oracle_sid }}
export ORACLE_HOME={{ oracle_home }}
export PATH=$PATH:$ORACLE_HOME/bin

$ORACLE_HOME/bin/sqlplus -s "/ as sysdba" <<!>> recover.log
     whenever sqlerror exit SQL.SQLCODE
     set pagesize 0
     set head off
     set feed off
     set echo off
     set verify off
     spool {{ tmp_dir }}/rename_log.sql
     select 'alter database rename file',''''||member||'''', 'to '||''''||'{{ bkup_mnt }}/oracopy/'||REGEXP_REPLACE(member,'^[^a-z]+')||''''||';' from v\$logfile
     /
     spool off
     @{{ tmp_dir }}/rename_log.sql
     exit;
!

export last_scn=`$ORACLE_HOME/bin/sqlplus -s "/ as sysdba" <<!!>> recover.log
     whenever sqlerror exit SQL.SQLCODE
     set pagesize 0
     set head off
     set feed off
     set echo off
     set verify off
     select max(next_change#)-1 from v\\$archived_log
     where name is not null;
     exit;
!!`

$ORACLE_HOME/bin/sqlplus -s "/ as sysdba" <<!!!>> recover.log
     whenever sqlerror exit SQL.SQLCODE
     recover automatic database until change $last_scn using backup controlfile;
     alter database open resetlogs;
     shutdown immediate;
     startup mount pfile='/home/oracle/{{ oracle_sid }}';
     exit;
!!!

exit
