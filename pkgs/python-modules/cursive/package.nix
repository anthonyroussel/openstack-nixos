{
  lib,
  buildPythonPackage,
  fetchPypi,

  # build-system
  pbr,
  setuptools,

  # dependencies
  castellan,
  cryptography,
  oslo-i18n,
  oslo-log,
  oslo-serialization,
  oslo-utils,

  # checks
  mock,
  oslotest,
  stestrCheckHook,
}:

buildPythonPackage rec {
  pname = "cursive";
  version = "0.4.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-tTlxcLgrIaOSxPjIqEC4eFkrkpXBduQjA4B54kA0+Kg=";
  };

  build-system = [
    pbr
    setuptools
  ];

  dependencies = [
    castellan
    cryptography
    oslo-i18n
    oslo-log
    oslo-serialization
    oslo-utils
  ];

  nativeCheckInputs = [
    mock
    oslotest
    stestrCheckHook
  ];

  pythonImportsCheck = [ "cursive" ];

  meta = {
    description = "Library for validation of digital signatures";
    homepage = "https://opendev.org/x/cursive";
    license = lib.licenses.asl20;
    teams = [ lib.teams.openstack ];
  };
}
