# pth_attack

Small sandbox project to experiment with Python `.pth` file behavior.

> [!CAUTION]
> This repository is an educational sandbox; do not use startup `.pth` execution patterns in production packages.

## Security context

This sandbox is inspired by a real supply-chain incident where a package shipped a
malicious top-level `.pth` file that executed on Python startup:

- [LiteLLM issue #24512: malicious `litellm_init.pth`](https://github.com/BerriAI/litellm/issues/24512)

Main takeaway: a `.pth` file at the root of `site-packages` can run code on
interpreter startup, even without importing that package.

## Prerequisites

- [uv](https://docs.astral.sh/uv/) installed
- Python `3.11` available locally

## Setup

From this directory run:

```bash
uv venv
source .venv/bin/activate
```

> [!NOTE]
> At this point, since no dependencies are installed, you can execute `python` or `python3` and see the normal python cli (not corrupted).

Now, let's execute the installation command below:

```bash
make install
```

This will:

- Ensure Python `3.11` is installed via `uv`
- Pin `.python-version` to `3.11`
- Recreate `.venv`
- Sync dependencies (including dev groups)

> [!WARNING]
> Your system should be corrupted now!. Try to execute again `python` or `python3`, you should see
> the following message has been injected in your python environment:
> ```shell
> SANDBOX .pth EXECUTED
> ```

## Reinstall from scratch

```bash
make reinstall
```

This removes `.venv` and runs `make install` again.

## Run the sample script

Execute the following command to run the sample `main.py` file.

```bash
python main.py
```

Expected output:

```text
SANDBOX .pth EXECUTED /YOUR_PATH/pth_attack/.venv/bin/python
Hello from pth-attack!
```

Run the package console script (configured in `pyproject.toml`):

```shell
# this runs the main function in greeter.py
make run-package-cli
```

Expected output:

```text
SANDBOX .pth EXECUTED /YOUR_PATH/pth_attack/.venv/bin/python
Hello from darioriverat-pth-attack package!
```

## Build and inspect wheel

Build package artifacts:

```bash
make build-package
```

Inspect wheel contents (to verify `.pth` is included):

```bash
make inspect-wheel
```

Look for `sandbox_startup.pth` in the wheel listing.

## Inspect site-packages and installed packages

```bash
bash see_packages.sh
```

This prints:

- The venv Python binary used (`.venv/bin/python`)
- The detected `site-packages` path(s)
- Installed packages (`pip list`)
