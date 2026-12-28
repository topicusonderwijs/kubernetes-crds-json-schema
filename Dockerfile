FROM python:3.15-alpine

# build.sh splits the file names on '_', which can't occur in a group, kind or version.
ENV FILENAME_FORMAT='{fullgroup}_{kind}_{version}'

WORKDIR /out/schemas

RUN wget -O /usr/local/bin/openapi2jsonschema https://raw.githubusercontent.com/yannh/kubeconform/v0.8.0/scripts/openapi2jsonschema.py \
 && chmod +x /usr/local/bin/openapi2jsonschema \
 && python3 -m pip install pyyaml

ENTRYPOINT ["/usr/local/bin/openapi2jsonschema"]
