FROM nixos/nix

# Nix package setup
ENV NIX_CONFIG="experimental-features = nix-command flakes"

RUN nix-channel --update

COPY vimnix-base.nix /tmp/vimnix-base.nix
RUN nix-build /tmp/vimnix-base.nix -o /vimnix-profile

ENV PATH="/vimnix-profile/bin:${PATH}"

# Container setup
WORKDIR /working-dir

# Make these files mutable to add a user
RUN rm /etc/passwd /etc/group /etc/shadow \
    && touch /etc/passwd /etc/group /etc/shadow \
    && chmod 644 /etc/passwd /etc/group \
    && chmod 600 /etc/shadow

# Create and switch to a user for development
RUN useradd -ms /vimnix-profile/bin/fish dev 
USER dev

# Execute in tmux for wm workflow
CMD ["tmux"]
