FROM alpine:latest

# Container setup
WORKDIR /working-dir

# Package installations
RUN apk -U upgrade
RUN apk add sudo xz shadow curl git bash fish tmux neovim

# system config


# Create and switch to a user for development
RUN useradd -ms /usr/bin/fish dev
USER dev

# Execute in tmux for wm workflow
CMD tmux
