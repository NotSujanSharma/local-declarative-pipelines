{ pkgs ? import <nixpkgs> {} }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    pyspark
    pyyaml
    pyarrow
    pandas
    numpy
    grpcio
    grpcio-status
    protobuf
    googleapis-common-protos
    zstandard
    pip
    virtualenv
  ]);
in
pkgs.mkShell {
  packages = [
    pythonEnv
    pkgs.python3Packages.pyspark  # provides bin/spark-submit, bin/spark-pipelines, bin/pyspark, bin/spark-shell
    pkgs.jdk17
  ];

  JAVA_HOME = "${pkgs.jdk17}";
  PYSPARK_PYTHON = "python3";
  PYSPARK_DRIVER_PYTHON = "python3";

  shellHook = ''
    echo "Java:    $(java -version 2>&1 | head -1)"
    echo "Python:  $(python3 --version)"
    echo "PySpark: $(python3 -c 'import pyspark; print(pyspark.__version__)')"
    echo "Try: spark-pipelines --help | pyspark | spark-submit"
  '';
}
