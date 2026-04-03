ARG BASE_IMAGE=library/debian:stable-slim

FROM docker.io/${BASE_IMAGE}

RUN <<-EOT sh
	set -eu

	apt-get update
	env DEBIAN_FRONTEND=noninteractive \
		apt-get install -y --no-install-recommends python3-pip \
		-o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold"
	apt-get clean && rm -rf /var/lib/apt/lists/* /var/lib/apt/lists/*

	pip3 install --root-user-action ignore --break-system-packages anki

	mkdir /data
EOT

ENV SYNC_BASE=/data
EXPOSE 8080/tcp

ENTRYPOINT ["python3"]
CMD ["-m","anki.syncserver"]
