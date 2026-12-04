package: defaults-nightly-o2
version: v1
# O2 nightly: O2 from a branch (o2_branch: dev, the default), viewed under a dated path.
# A branch is hashed by its commit, so a moved tag cannot pass for old content.
# Use: --defaults o2::alidist::nightly-o2 (and CVMFS_RELEASE_VIEW=true, as nightly-root).
valid_defaults_exempt: true
variables:
  o2_branch: dev

system:
  cvmfs_releases_template:    ""
  cvmfs_views_template:       "{prefix}/nightlies/O2/{install_dir}/{day}"

overrides:
  O2:
    version: "%(tag_basename)s"
    tag: "%(o2_branch)s"
---
