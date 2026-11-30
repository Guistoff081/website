# Portfolio storage recovery

The volume mounted at /rails/storage contains the SQLite databases and Active Storage uploads. A recovery point includes the whole volume and the revision of the image that wrote to it. Keep the matching Rails secrets and runtime settings in the hosting platform or secret store.

## Back up before a deploy

1. Record the current image digest and the name of the volume mounted at /rails/storage. Inspect the actual container mounts when Coolify generates the volume name. Confirm that the mount type is volume before using the commands below.
2. Stop the web deployment and any separate job worker. Every process that writes to this volume must be stopped during the archive.
3. Use the image matching the stopped deployment to create a read-only backup. Replace the example values with the verified image and volume names.

~~~bash
image='registry.example.com/portfolio@sha256:REPLACE_WITH_IMAGE_DIGEST'
storage_volume='REPLACE_WITH_STORAGE_VOLUME'
archive="/path/to/backups/portfolio-$(date -u +%Y%m%dT%H%M%SZ).tar.gz"

docker volume inspect "$storage_volume" >/dev/null
(
  set -o noclobber
  umask 077
  docker run --rm --network none --user 1000:1000 --entrypoint tar \
    --mount "type=volume,source=$storage_volume,target=/data,readonly" \
    "$image" -C /data -czf - . > "$archive"
)
gzip -t "$archive"
tar -tzf "$archive"
~~~

Confirm that the archive contains the expected SQLite files and uploads. Store the archive and the release reference in protected off-server storage. Resume the application after the backup or continue the planned deployment.

## Restore and verify

Restore a trusted backup to a new, empty volume. Use the image matching the backup and preserve the original volume for recovery.

~~~bash
gzip -t "$archive"
restored_volume='REPLACE_WITH_NEW_RECOVERY_VOLUME'

docker volume create "$restored_volume"
docker run --rm --interactive --network none --user 0:0 --entrypoint sh \
  --mount "type=volume,source=$restored_volume,target=/data" \
  "$image" -ec 'test -z "$(ls -A /data)"; tar --no-same-owner -xzf - -C /data; chown -R 1000:1000 /data' \
  < "$archive"
~~~

1. Boot the matching image with the restored volume at /rails/storage. Use the saved runtime settings and secret key material. Keep the production proxy on the existing application while verifying the restored deployment in a protected environment.
2. Run the portfolio smoke test, sign in to the editor and open a known article and upload from the backup. Confirm the job worker starts and note the timestamp of the data recovered.
3. After approval, point the production application at the verified recovery volume and matching image. Repeat the smoke test against the public HTTPS origin.

The container CI rehearses this sequence with a disposable volume, a SQLite record and the associated upload.

[Docker volume backup and restore](https://docs.docker.com/engine/storage/volumes/#back-up-restore-or-migrate-data-volumes)
