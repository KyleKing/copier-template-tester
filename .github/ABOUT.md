# `.github` README

## Links

The workflows were influenced by these examples:

- [uv GitHub integration](https://docs.astral.sh/uv/guides/integration/github)
- [Re-engineering the SciPy pipelines](https://labs.quansight.org/blog/2021/10/re-engineering-cicd-pipelines-for-scipy/)
- [GitHub Actions best practices](https://www.datree.io/resources/github-actions-best-practices)
- [Events that trigger workflows](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows).
    A workflow with `workflow_dispatch`
    [can run from the CLI](https://docs.github.com/en/actions/managing-workflow-runs/manually-running-a-workflow)

## CLI Notes

```bash
gh workflow view
gh run list --workflow ci_pipeline.yml
gh workflow run <filename>.yml --ref <branch> --field <key>=<var>
```
