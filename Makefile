install:
	uv python install 3.11 && \
	uv python pin 3.11 && \
	uv venv --clear && \
	uv sync --all-groups && \
	echo "RUN: source .venv/bin/activate"

reinstall:
	rm -Rf .venv && \
	make install

clean-build:
	rm -rf dist/ && \
	rm -rf *.egg-info

build-package: clean-build
	uv run --group dev python -m build

inspect-wheel:
	uv run --group dev python -m zipfile -l dist/*.whl

run-package-cli:
	uv run darioriverat-pth-attack

publish-test:
	uv run --group dev python -m twine upload --repository testpypi dist/*

publish-prod:
	uv run --group dev python -m twine upload --repository pypi dist/*

build-standalone:
	uv run --group dev pyinstaller --clean --noconfirm --name darioriverat-pth-attack --onefile main.py

build-deb-linux: build-standalone
	./scripts/package_deb.sh