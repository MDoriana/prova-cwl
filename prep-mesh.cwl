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
    mkdir -p constant/geometry

    . /opt/openfoam10/etc/bashrc
    . $WM_PROJECT_DIR/bin/tools/RunFunctions

    cp $FOAM_TUTORIALS/resources/geometry/motorBike.obj.gz constant/geometry/
    runApplication surfaceFeatures
    runApplication blockMesh


outputs:
  case_dir_out:
    type: Directory
    outputBinding:
      glob: "motorbike"
