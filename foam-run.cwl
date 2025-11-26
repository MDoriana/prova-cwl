cwlVersion: v1.0
class: CommandLineTool
baseCommand: [bash, -c]

inputs:
  case_dir:
    type: Directory

arguments:
  - |
    cp -r "$(inputs.case_dir.path)" ./motorbike
    cd motorbike

    . /opt/openfoam10/etc/bashrc
    . $WM_PROJECT_DIR/bin/tools/RunFunctions

    runParallel patchSummary
    runParallel potentialFoam
    runParallel simpleFoam

    runApplication reconstructParMesh -constant
    runApplication reconstructPar -latestTime


outputs:
  case_dir_out:
    type: Directory
    outputBinding:
      glob: "motorbike"

