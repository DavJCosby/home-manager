let
  block = color: "bold fg:#272e33 bg:${color}";
  runtime = name: {
    style = block "#dbbc7f";
    format = "[ ${name} $version ]($style)";
  };
in {
  add_newline = false;
  format = "$directory$git_branch$git_status$nodejs$python$rust$golang$java$ruby$cmd_duration$status$character";
  directory = {
    style = block "#a7c080";
    format = "[ 📁 $path$read_only ]($style)";
    truncate_to_repo = false;
    truncation_length = 4;
  };
  git_branch = {
    style = block "#7fbbb3";
    format = "[ ⑂ $branch ]($style)";
  };
  git_status = {
    style = block "#7fbbb3";
    format = "([$all_status$ahead_behind ]($style))";
  };
  nodejs = runtime "node";
  python = runtime "py";
  rust = runtime "rust";
  golang = runtime "go";
  java = runtime "java";
  ruby = runtime "ruby";
  cmd_duration = {
    min_time = 2000;
    style = block "#d699b6";
    format = "[ $duration ]($style)";
  };
  status = {
    disabled = false;
    style = block "#e67e80";
    format = "[ exit $status ]($style)";
  };
  character = {
    success_symbol = "[ ❯](bold #a7c080)";
    error_symbol = "[ ❯](bold #e67e80)";
  };
}
