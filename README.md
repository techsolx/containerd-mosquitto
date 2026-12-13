# Name of Project

eclipse-mosquitto containerd: **containerd-mosquitto**

## Getting Started

I am using [containerd](https://github.com/containerd/containerd) and [nerdctl](https://github.com/containerd/nerdctl) as I transition away from Docker.

Follow the instructions here [eclipse-mosquitto](https://hub.docker.com/_/eclipse-mosquitto/).
Set up your mosquitto.conf file with instructions from [mosquitto.org](https://mosquitto.org/man/mosquitto-conf-5.html).

### Assumptions:

* linux based system running...
* containerd
* nerdctl, or podman or docker

### Description

My file structure looks like this:
```bash
containerd-mosquitto
├── compose.yaml
├── create-touch-files.sh
├── LICENSE
├── mosquitto
│   ├── config
│   │   ├── mosquitto.conf
│   │   └── password_file
│   ├── data
│   │   └── mosquitto.db
│   └── log
│       └── mosquitto.log
└── README.md
```
In the top level [.gitignore](.gitignore) I have ignored the password_file and the mosquitto.db files.

I also have .gitignore inside [mosquitto/data/.gitignore](mosquitto/data/.gitignore) and [mosquitto/log/.gitignore](mosquitto/log/.gitignore) to ensure that empty folders are within the git blob.

I had problems with ownership of the log and password files. To tried fix it by adding
my user as the user to run the container. [In work...](https://github.com/techsolx/containerd-mosquitto/issues/6)

Nothing worked, short of building my own I just gave up and will wait on the issue noted above.

To help set thing up, I added the bash script [create-touch-files.sh](create-touch-files.sh)

I run the broker with a user and password setup, see Installing below.
To bypass that set `allow_anomymous true` in the [mosquitto.conf](mosquitto/config/mosquitto.conf) file.

### Prerequisites

A need for a broker, running with a containerd setup.

### Installing

Fork then clone the repo.

Set up the directory structure, run the commands:

```bash
./create-touch-files.sh
```
This primes the directory structure to hold the correct files with the correct permissions to run the container.

Now launch the container:
```bash
nerdctl compose -f compose.yaml up --detach
```
or `podman` or `docker` in place of `nerdctl`, if you use those.

Follow the logs with:
```bash
nerdctl logs -f mosquitto
```
You will notice errors with permissions and access to the `password_file`.

To set a non-anonymous user, in this case named `iot` and `password` run the command:
```bash
nerdctl compose exec mosquitto mosquitto_passwd /mosquitto/config/password_file iot
```
It will ask for the `Password:` twice to verify. This will save into the `mosquitto/config/password_file`

## Running the tests

Test the system by using [mosquitto_pub](https://mosquitto.org/man/mosquitto_pub-1.html) and [mosquitto_sub](https://mosquitto.org/man/mosquitto_sub-1.html) commands.

## Versioning

The more I look the more I am a fan of semver...

## Authors

* **John MacTavish** - *Initial work* -
[TechSolX](https://github.com/techsolx)

See also the list of [contributors](https://github.com/techsolx/containerd-mosquitto/graphs/contributors)) who participated in this project.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details

## Acknowledgments

* Stack Overflow for all the stuff I can't remember.
* Tom at [raspi.dev](https://raspi.dev/posts/setup-mosquitto) for getting me started
