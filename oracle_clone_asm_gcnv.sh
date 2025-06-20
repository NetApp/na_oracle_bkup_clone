#/usr/bin/sh

log=/home/admin/na_oracle_clone_gcnv/logs/ora_clone_`date +"%Y-%m%d-%H%M%S"`.log

echo "Begin Oracle standby DB clone or refresh at `date +"%Y-%m%d-%H%M%S"`" >> $log

export PATH=/home/admin/google-cloud-sdk/bin:$PATH
cd /home/admin/na_oracle_clone_gcnv
/home/admin/.local/bin/ansible-playbook -i hosts oracle_clone_asm_gcnv.yml -u admin -e @vars/vars.yml >> $log 2>&1

echo "End Oracle standby DB clone or refresh at `date +"%Y-%m%d-%H%M%S"`" >> $log
