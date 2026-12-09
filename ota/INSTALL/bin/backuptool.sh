#!/sbin/sh
# Minimal no-op backuptool stub.
#
# build/make/tools/releasetools/non_ab_ota.py always emits
#   UnpackPackageDir("install", "/tmp/install")
#   SetPermissionsRecursive("/tmp/install", ...)
#   RunBackup("backup" / "restore")
# and copies the zip's install/ tree from <target_files>/INSTALL/. This device
# tree ships no real backuptool, so without this stub the updater aborts with
#   set_metadata_recursive: Error on lstat of "/tmp/install"
# (error 25, updater exit 1) before touching any partition.
# The stub does nothing and never touches /data.
exit 0
