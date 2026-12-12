# Name of Project

eclipse-mosquitto container config

## Getting Started

I am using containerd and nerdctl.
Follow the instructions here [eclipse-mosquitto](https://hub.docker.com/_/eclipse-mosquitto/)
Set up your mosquitto.conf file with instructions from [mosquitto.org](https://mosquitto.org/man/mosquitto-conf-5.html)

### Assumptions:

* containerd system
* nerdctl, or podman or docker

### Description

My file structure looks like this:
```bash
.
├── compose.yaml
├── .editorconfig
├── .gitignore
├── LICENSE
├── mosquitto
│   ├── config
│   │   ├── mosquitto.conf
│   │   └── password_file
│   ├── data
│   │   ├── .gitignore
│   │   └── mosquitto.db
│   └── log
│       ├── .gitignore
│       └── mosquitto.log
├── orig.env
├── .pre-commit-config.yaml
└── README.md
```
In the top level [.gitignore](.gitignore) I have ignored the password_file and the mosquitto.db files.

I also have .gitignore inside [mosquitto/data/.gitignore](mosquitto/data/.gitignore) and [mosquitto/log/.gitignore](mosquitto/log/.gitignore) to ensure that empty folders are within the git blob.

I had problems with ownership of the log and password files. To tried fix it by adding
my user as the user to run the container. [In work...](https://github.com/techsolx/mqtt/issues/6)

Note the line in the compose.yaml file:
```bash
    user: ${UID:-1883}:${GID:-1883}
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
