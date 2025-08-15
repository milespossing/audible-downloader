pushd downloads

audible download --asin $1 --overwrite --aaxc -j 10 --chapter -y
audible decrypt -a -d /mnt/media/audiobooks --overwrite -r
rm *

popd

