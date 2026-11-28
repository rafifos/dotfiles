function refreshenv --description "Resets the environment (by deleting $__fish_config_dir/fish_variables)."
    test -f $__fish_config_dir/fish_variables; and command rm $__fish_config_dir/fish_variables; and echo 'Done.'
end
