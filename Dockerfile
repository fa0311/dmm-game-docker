ARG BASE_TAG="develop"
ARG BASE_IMAGE="core-ubuntu-jammy"
FROM kasmweb/$BASE_IMAGE:$BASE_TAG

USER root

ENV HOME /home/kasm-default-profile
ENV STARTUPDIR /dockerstartup
WORKDIR $HOME

### Envrionment config
ENV DEBIAN_FRONTEND noninteractive
ENV KASM_RX_HOME $STARTUPDIR/kasmrx
ENV INST_SCRIPTS $STARTUPDIR/install


### Install Tools
COPY ./workspaces-images/src/ubuntu/install/tools $INST_SCRIPTS/tools/
RUN bash $INST_SCRIPTS/tools/install_tools_deluxe.sh  && rm -rf $INST_SCRIPTS/tools/

# Install Utilities
COPY ./workspaces-images/src/ubuntu/install/misc $INST_SCRIPTS/misc/
RUN bash $INST_SCRIPTS/misc/install_tools.sh && rm -rf $INST_SCRIPTS/misc/

# Install Google Chrome
COPY ./workspaces-images/src/ubuntu/install/chrome $INST_SCRIPTS/chrome/
RUN bash $INST_SCRIPTS/chrome/install_chrome.sh  && rm -rf $INST_SCRIPTS/chrome/

### Install Sublime Text
COPY ./workspaces-images/src/ubuntu/install/sublime_text $INST_SCRIPTS/sublime_text/
RUN bash $INST_SCRIPTS/sublime_text/install_sublime_text.sh  && rm -rf $INST_SCRIPTS/sublime_text/

### Install WINE
COPY ./workspaces-images/src/ubuntu/install/wine $INST_SCRIPTS/wine/
RUN bash $INST_SCRIPTS/wine/install_wine.sh  && rm -rf $INST_SCRIPTS/wine/

### Install DMMGamePlayerFastLauncher CLI
RUN apt-get update \
  && apt-get install -y --no-install-recommends python3 \
  && rm -rf /var/lib/apt/lists/*
COPY --from=ghcr.io/astral-sh/uv:0.13.10 /uv /usr/local/bin/uv
# The dependencies of cli.py, at the versions of uv.lock, in /opt/dgpfl-deps/.venv
COPY ./DMMGamePlayerFastLauncher/pyproject.toml ./DMMGamePlayerFastLauncher/uv.lock /opt/dgpfl-deps/
RUN uv sync --directory /opt/dgpfl-deps --locked --no-default-groups --no-cache --python /usr/bin/python3
COPY ./DMMGamePlayerFastLauncher/DMMGamePlayerFastLauncher /opt/dgpfl

COPY ./bin/dgp /usr/local/bin/dgp
RUN chmod +x /usr/local/bin/dgp

### Desktop launcher (copied to the home directory on startup by kasm profile sync)
COPY ./launch/ $HOME/Desktop/
RUN chmod +x $HOME/Desktop/*.sh $HOME/Desktop/*.desktop

#ADD ./src/common/scripts $STARTUPDIR
RUN $STARTUPDIR/set_user_permission.sh $HOME

RUN chown 1000:0 $HOME

ENV HOME /home/kasm-user
WORKDIR $HOME
RUN mkdir -p $HOME/games $HOME/.wine $HOME/.dmmgameplayerfastlauncher && chown -R 1000:0 $HOME

USER 1000

CMD ["--tail-log"]
