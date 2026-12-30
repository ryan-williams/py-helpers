# Example: install py-helpers on Ubuntu
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt-get install -y git python-is-python3 wget
WORKDIR /root

# In interactive shells, `. <(curl -L https://j.mp/_rc) ryan-williams/py-helpers` is my preferred one-liner, but below
# is an equivalent formulation that works in a Docker build.
RUN wget -qO- https://j.mp/_rc | bash -s ryan-williams/py-helpers
SHELL ["bash", "-ic"]

# As an example, invoke some helpers defined/exported in .py-rc
RUN pci sys stderr  # Verify that `python -c 'from sys import stderr'` works
RUN py 2+2  # 4; short for `python -c 'print(2+2)'`
