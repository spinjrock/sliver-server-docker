# Sliver Server Container by Spinjrock

## Setup
Build the container with `podman build . -t sliver-server:latest`
Start the container with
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
Operator files can be generated, and places in the /root/.sliver/operators
directory, this allows you to get them out of the container. From there,
distribute them however you would prefer. The shares volumes is my preferred
way. It maps to my internal distribution tools.

## Networking
This container is recommended to use with host networking. I don't really like
host networking either. But, considering the dynamic nature of listeners that
sliver starts and stops. It's most usable this way.

## Building
Nothing facy, just run
```
podman build -t <preferred-name> -f Dockerfile
# Optionally to export to a tarball
podman save <preferred-name> -o <preferred-name>.tar
```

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
