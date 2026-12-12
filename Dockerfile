FROM alpine:latest

# Add sudo group, install the package, and configure passwordless sudo
# !!! required for rootless nix installation !!! 
RUN apk -U upgrade && apk --no-cache add bash sudo shadow curl xz tmux \
&& addgroup -S sudo \
&& echo "%sudo ALL=(ALL:ALL) NOPASSWD:ALL" >> /etc/sudoers

# This line in /etc/profile overwrites the user $PATH so comment it
RUN sed -i 's|^export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"|# &|' /etc/profile

# Add the user with from build args default to dev
ARG DOCKER_USER=dev
RUN useradd -ms /bin/bash -G sudo $DOCKER_USER
USER $DOCKER_USER
ENV USER=$DOCKER_USER

# Install rootless single user nix
RUN curl -L https://nixos.org/nix/install | sh -s -- --no-daemon --yes
ENV NIX_CONFIG="experimental-features = nix-command flakes"

COPY vimnix-base.nix /tmp/vimnix-base.nix
RUN . /home/${USER}/.nix-profile/etc/profile.d/nix.sh \
	&& nix-build /tmp/vimnix-base.nix -o ~/.vimnix-profile

# Place Nix profile into user $PATH
ENV PATH="/home/${USER}/.vimnix-profile/bin:${PATH}"

# dockerrun.sh working-dir volume mount point
WORKDIR /working-dir

# Execute in tmux for wm workflow
CMD ["tmux"]

