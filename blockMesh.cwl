cwlVersion: v1.0
class: CommandLineTool

baseCommand: [bash, -c]

inputs:
  case_dir:
    type: Directory

arguments:
  - |
    cd "$(inputs.case_dir.path)"
    . /opt/openfoam10/etc/bashrc
    runApplication blockMesh

outputs:
  case_dir_out:
    type: Directory
    outputBinding:
      glob: "."
