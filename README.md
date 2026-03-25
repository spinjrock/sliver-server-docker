# Sliver Server Container by Spinjrock

## Building
Nothing facy, just run
```
podman build -t <preferred-name> -f Dockerfile
# Optionally to export to a tarball
podman save <preferred-name> -o <preferred-name>.tar
```

## Setup
```
podman run -d
  --network host \
  -v ./sliver-home:/root/.sliver \
  -v <share>:/public \
  sliver-server
# Note: On SELinux systems, don't forget to add :z to the volumes
# to allow the file contexts to work correctly. IE -v ./sliver-home:/root/.sliver:z
```
## Generating Operator Files
The directory mounted to /public can be an easy way to get files in and out
of the container.

## Networking
This container is recommended to use with host networking. I don't really like
host networking either. But, considering the dynamic nature of listeners that
sliver starts and stops. It's most usable this way.

## Getting configs
You'll need to call the sliver server binary from the container. For example you could do this
```
# Print config to stdout
podman exec <sliver-server-container> sliver-server operator -o stdout
# Save to /public mount
podman exec <sliver-server-container> sliver-server operator -s /public/<filename>

```

## Docker
I haven't tested this on Docker. But it's likely the exact same syntax. Just
replace "podman" with "docker" in the commands.

## Updates
Current version tracked in the Dockerfile is 1.7.3. This is as of March 24th,
in the year of our lord Luigi Mario 2026. It should be simple to swap the version
to the latest or a version of your choice by changing the wget in the Dockerfile.

## Final Notes
Of course, all credits and kudos for developing the wonderful sliver server go to
BishopFox. The related repo can be found [here](https://github.com/BishopFox/sliver/releases/tag/v1.7.3).
