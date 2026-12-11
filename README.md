# Name of Project

eclipse-mosquitto container config

## Getting Started

I am using containerd and nerdctl.
Follow the instructions here [eclipse-mosquitto](https://hub.docker.com/_/eclipse-mosquitto/)

### Assumptions:

* containerd system
* nerdctl, or podman or docker

### Description

I had problems with ownership of the log and passowrd files. To fix it I added
my user as the user to run the container. After that the permissions worked.

Note the line in the compose.yaml file:
```bash
    user: ${UID:-1000}:${GID:-1000}
```

I pull those from the environment file .env, or the other default locations.

### Prerequisites

A need for a broker.

### Installing

Fork then clone the repo, run the commands

## Running the tests

Run tests to ensure that required is installed.

## Versioning

The more I look the more I am a fan of semver...

## Authors

* **John MacTavish** - *Initial work* -
[TechSolX](https://github.com/techsolx)

See also the list of
[contributors](https://github.com/techsolx/mqtt/graphs/master)
who participated in this project.

## License

This project is licensed under the MIT License - see the
[LICENSE](LICENSE) file for details

## Acknowledgments

* Stack Overflow for all the other stuff I can't remember.
