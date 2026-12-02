# Style Guide

## Git

[Commitizen](https://github.com/commitizen-tools/commitizen) builds the [changelog](https://keepachangelog.com/en/1.0.0/) and picks the next [semver](https://semver.org/) version from [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/), so every commit subject takes the form `type(scope): description`.

### Types and scopes

- `fix`: a bug fix (patch bump)
- `feat`: a new feature (minor bump)
- `docs`: documentation only
- `style`: formatting that does not change meaning
- `perf`: a performance improvement
- `refactor`: production code that is not a `fix`, `feat`, or `perf`
- `test`: adding or correcting tests
- `build`: build system or dependency changes
- `ci`: CI configuration and scripts
- A `!` after the type or scope marks a breaking change (major bump), as in `refactor!: drop support for Node 6`

The scope is optional and names a class, file, or issue, as in `build(uv): bump requests to v3` or `style(#32): add missing type annotations`.
When a commit fits more than one type, split it.

### Commit messages

Write the subject as a lowercase verb phrase and keep it near 50 characters (72 at most).
A diff shows what changed and the body explains why, so add a body only when the reason is not obvious from the subject.
See [How to Write a Git Commit Message](https://chris.beams.io/posts/git-commit/) for the reasoning.

Examples:

- `fix(roles): bug in admin role permissions`
- `feat(api): endpoints for the customer dashboard`
- `build(pip): upgrade package to remove vulnerabilities`

### Issue labels and milestones

Labels are defined in [labels.yml](https://github.com/kyleking/.github/labels.yml).
Milestones follow [Ian Bicking's scheme](https://www.ianbicking.org/blog/2014/03/use-github-issues-to-organize-a-project.html):

- `Current Tasks` holds the work in progress (rename it per sprint or release)
- `Next Tasks` holds work likely to start soon and is never renamed, so nothing joins the next iteration by default
- `Blue Sky` holds work unlikely to start soon
- An issue with no milestone has not been triaged

## Python

- `ruff` lints and formats, configured in `pyproject.toml`
- Annotate public functions and keep mypy and pyright passing
- Document public modules, classes, and functions with a one-line docstring, and add detail only for behavior the signature does not show

## ADRs

Write an Architecture Decision Record when a decision affects several components or is expensive to reverse: choosing a framework, adopting or retiring a technology, or settling a technical debate.
Follow the [MADR template](https://adr.github.io/madr/).
For a smaller decision, a one-line [Y-statement](https://medium.com/olzzio/y-statements-10eb07b5a177) is enough.
