LAST_IMPORT=$(cat ./last-import.txt)

pushd downloads

audible download --start-date $LAST_IMPORT --all --overwrite --aax-fallback -j 10 --chapter -y
audible decrypt -arfd /mnt/media/audiobooks --overwrite
rm *

popd

echo $(date --utc +%Y-%m-%dT%H:%M:%S) > ./last-import.txt

