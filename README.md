# Log Archive Tool

A simple Bash script to compress and archive logs on a set schedule.

## Usage

```sh
./log-archive.sh <log-directory>
```

- `<log-directory>`: Path to the directory containing logs you want to archive.

## Features

- Compresses all files in the specified log directory into a timestamped `.tar.gz` archive.
- Stores archives in a `log_archives` directory.
- Logs each archive operation in `log_archives/archive_log.txt`.

## Example

```sh
./log-archive.sh /var/log/myapp
```

## Project URL

For more details, visit the [Log Archive Tool project page](https://roadmap.sh/projects/log-archive-tool).