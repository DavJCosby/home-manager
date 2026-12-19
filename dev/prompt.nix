let
  block = color: "bold fg:#272e33 bg:${color}";
in {
  add_newline = false;
  format = "[ ](${block "#a7c080"})\${env_var.DEV_PATH_PREFIX}$directory$git_branch$cmd_duration$status$character";
  env_var.DEV_PATH_PREFIX = {
    style = block "#a7c080";
    format = "[$env_value]($style)";
  };
  directory = {
    style = block "#a7c080";
    format = "[$path$read_only ]($style)";
    truncate_to_repo = false;
    truncation_length = 2;
    truncation_symbol = "";
  };
  git_branch = {
    style = block "#d699b6";
    format = "[ ⑂ $branch ]($style)";
  };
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
