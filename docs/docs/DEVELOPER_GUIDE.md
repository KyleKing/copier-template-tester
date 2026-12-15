# Developer Notes

## Local Development

```sh
git clone https://github.com/kyleking/copier-template-tester.git
cd copier-template-tester
uv sync --all-extras

# See the available tasks
uv run calcipy
# Or use the local `run` file, which can extend calcipy
./run

# Run the default task list (lint, auto-format, test coverage, etc.)
./run main

# Make code changes and run specific tasks as needed:
./run lint.fix test
```

Write `docs/docs/CODE_TAG_SUMMARY.md` (gitignored, built by the docs workflow) with `./run tags`.

### Maintenance

Upgrade dependencies with:

```sh
uv lock --upgrade
uv sync --all-extras
```

## Publishing

A pushed tag triggers a GitHub Actions publish to PyPI through Trusted Publishing.

```sh
./run release              # bump the version, tag, and push (the tag triggers the publish)
./run release --suffix=rc  # For pre-releases
```

### Initial Setup

One-time setup to enable PyPI Trusted Publishing:

**Configure GitHub Environments**

Repository Settings → Environments:
- Create `testpypi` environment (no protection rules)
- Create `pypi` environment with "Required reviewers" enabled

**Register Trusted Publishers**

PyPI: https://pypi.org/manage/project/copier_template_tester/settings/publishing/
- Owner: `kyleking`
- Repository: `copier-template-tester`
- Workflow: `publish.yml`
- Environment: `pypi`
    - Or environment `testpypi` (for [TestPyPI](https://test.pypi.org/manage/account/publishing))

### Manual Publishing

To publish by hand:

```sh
export UV_PUBLISH_TOKEN=pypi-...
uv build
uv publish
```

## Current Status

<!-- {cts} COVERAGE -->

| File                                                  | Statements | Missing | Excluded | Coverage |
|-------------------------------------------------------|-----------:|--------:|---------:|---------:|
| `copier_template_tester/__init__.py`                  | 4          | 0       | 0        | 100.0%   |
| `copier_template_tester/_config.py`                   | 15         | 0       | 3        | 100.0%   |
| `copier_template_tester/_output_reporter.py`          | 43         | 0       | 0        | 100.0%   |
| `copier_template_tester/_pre_commit_support.py`       | 13         | 0       | 0        | 93.3%    |
| `copier_template_tester/_runtime_type_check_setup.py` | 13         | 0       | 37       | 100.0%   |
| `copier_template_tester/_write_output.py`             | 135        | 0       | 32       | 99.4%    |
| `copier_template_tester/main.py`                      | 82         | 1       | 43       | 98.0%    |
| **Totals**                                            | 305        | 1       | 115      | 98.9%    |

Generated on: 2026-09-02

<!-- {cte} -->
