"""Generate paths, including control characters that cannot appear in target labels."""

def _pruning_inputs_impl(ctx):
    files = [ctx.actions.declare_file(path) for path in ctx.attr.paths]
    for f in files:
        ctx.actions.write(f, "content")
    return [DefaultInfo(files = depset(files))]

pruning_inputs = rule(
    implementation = _pruning_inputs_impl,
    attrs = {"paths": attr.string_list(mandatory = True)},
)
