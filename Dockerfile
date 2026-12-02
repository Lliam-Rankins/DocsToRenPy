FROM python:3.12-slim
RUN pip install --no-cache-dir pytest ruff
ENV TEST="false"
ENV LINT="false"

# Set work dir and copy the repo from the runner
WORKDIR /opt/app
COPY . .

# Run ruff when LINT=true or pytest when TEST=true
CMD if [ "$LINT" = "true" ]; then ruff check .; elif [ "$TEST" = "true" ]; then python -m pytest; fi