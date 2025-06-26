na_oracle_bkup_clone
=========
The solution provides an Ansible-based automation toolkit for setting up, cloning, and refreshing Oracle clone databases from the Oracle database image backup copy residing in NetApp cloud volumes available from public cloud platform. The toolkit initially supports the Google Cloud NetApp Volumes (GCNV) but may be expanded to support other cloud volumes such as Azure NetApp Files or Amazon FSx for ONTAP.
 
For detailed instructions, please refer to solutions document:https://docs.netapp.com/us-en/netapp-solutions/databases/automation_ora_bkup_clone.html

License
-------

By accessing, downloading, installing or using the content in this repository, you agree the terms of the License laid out in [License](license.txt) file.

Note that there are certain restrictions around producing and/or sharing any derivative works with the content in this repository. Please make sure you read the terms of the [License](license.txt) before using the content. If you do not agree to all of the terms, do not access, download or use the content in this repository.

Requirements
------------

    Ansible version: 2.10 and above
    Python 3
    Python libraries:
    netapp-lib
    xmltodict
    jmespath

    ONTAP Cluster: 9.3-9.13

    Oracle Linux 7/8.2
    RHEL 7/8


Tags Info
---------


Author Information
------------------

allen.cao@netapp.com
NetApp Solutions Engineering
