cwlVersion: v1.0
class: Workflow

inputs:
  case_dir:
    type: Directory

steps:
  prep:
    run: extra/prep-mesh.cwl
    in:
      case_dir: case_dir
    out: [case_dir_out]

  decompose:
    run: extra/decompose-snappy.cwl
    in:
      case_dir: prep/case_dir_out
    out: [case_dir_out]

  foam_run:
    run: extra/foam-run.cwl
    in:
      case_dir: decompose/case_dir_out
    out: [case_dir_out]

outputs:
  case_dir_out:
    type: Directory
    outputSource: foam_run/case_dir_out
