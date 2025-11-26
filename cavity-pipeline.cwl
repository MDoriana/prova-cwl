cwlVersion: v1.0
class: Workflow

inputs:
  case_dir:
    type: Directory

steps:
  blockMesh:
    run: blockMesh.cwl
    in:
      case_dir: case_dir
    out: [case_dir_out]

  icoFoam:
    run: icoFoam.cwl
    in:
      case_dir: blockMesh/case_dir_out
    out: [case_dir_out]

outputs:
  case_dir_out:
    type: Directory
    outputSource: icoFoam/case_dir_out
