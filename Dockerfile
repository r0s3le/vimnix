FROM alpine:latest

# Add sudo group, install the package, and configure passwordless sudo
# !!! required for rootless nix installation !!!
RUN apk -U upgrade && apk --no-cache add bash sudo shadow curl xz tmux \
	&& addgroup -S sudo \
	&& echo "%sudo ALL=(ALL:ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN useradd -mG sudo dev
USER dev
ENV USER="dev"

# Install rootless single user nix
RUN curl -L https://nixos.org/nix/install | sh -s -- --no-daemon --yes
ENV NIX_CONFIG="experimental-features = nix-command flakes"

COPY vimnix-base.nix /tmp/vimnix-base.nix
#RUN sudo chown -R dev /nix \
#&& . /home/dev/.nix-profile/etc/profile.d/nix.sh \
#&& nix-build /tmp/vimnix-base.nix -o /vimnix-profile

#ENV PATH="/vimnix-profile/bin:${PATH}"

# Container setup
WORKDIR /working-dir

# Execute in tmux for wm workflow
CMD ["tmux"]
