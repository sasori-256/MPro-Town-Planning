{
  pkgs,
  ...
}:

{
  # https://devenv.sh/languages/
  languages.java = {
    enable = true;
    jdk.package = pkgs.jdk25;
    gradle.enable = true;
  };

  # https://devenv.sh/basics/
  enterShell = ''
    if [ -f ./gradlew ] && [ ! -x ./gradlew ]; then
      chmod +x ./gradlew
    fi
    java --version
  '';

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';

  # https://devenv.sh/git-hooks/
  # git-hooks.hooks.shellcheck.enable = true;

  # See full reference at https://devenv.sh/reference/options/
}
