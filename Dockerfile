FROM registry.gitlab.com/soulint/fmm:manual

EXPOSE 5000

COPY ./example $HOME/example
ENV BASEPATH=$HOME/example/web_demo
ENV CONFIG=stmatch_config_osmnx-daegu.json
ENV SCRIPT=web_demo.py

CMD cd "$BASEPATH" && python "$SCRIPT" -c "$CONFIG"