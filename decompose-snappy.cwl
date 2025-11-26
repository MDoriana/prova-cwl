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
    
    runApplication decomposePar -copyZero
    runApplication snappyHexMesh -overwrite          

outputs:
  case_dir_out:
    type: Directory
    outputBinding:
      glob: "motorbike"

