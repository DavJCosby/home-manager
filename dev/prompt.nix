let
  block = color: "bold fg:#272e33 bg:${color}";
  badge = color: symbol: "[ ${symbol} ](${block color})";
  runtime = name: {
    style = block "#dbbc7f";
    format = "[ ${name} $version ]($style)";
  };
in {
  add_newline = false;
  format = "[ ](${block "#a7c080"})\${env_var.DEV_PATH_PREFIX}$directory$git_branch$git_status$nodejs$python$rust$golang$java$ruby$cmd_duration$status$character";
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
    style = block "#7fbbb3";
    format = "[ ⑂ $branch ]($style)";
  };
  git_status = {
    format = "$all_status$ahead_behind";
    modified = badge "#dbbc7f" "!";
    staged = badge "#a7c080" "+";
    untracked = badge "#83c092" "?";
    deleted = badge "#e67e80" "✘";
    conflicted = badge "#e67e80" "=";
    renamed = badge "#7fbbb3" "»";
    stashed = badge "#d699b6" "\\$";
    ahead = badge "#a7c080" "⇡";
    behind = badge "#e69875" "⇣";
    diverged = badge "#e67e80" "⇕";
    typechanged = badge "#e69875" "T";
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
