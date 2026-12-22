def "main _completion bash" [--install] {
    let script_name = $env.PROCESS_PATH | path basename 
    if $install {
        let completion = $env.PROCESS_PATH | path join .../share/bash-completion/completions $script_name
        main _completion bash | save -f $completion
    } else {
$'_($script_name)('(')) {
    < <('(')($script_name) _completion bash complete "${COMP_LINE}") mapfile -d '' -t COMPREPLY
}
complete -F _($script_name) ($script_name)
'
    }
}

def "main _completion bash complete" [line] {
    # let line = $args | str join ' '
    $line | commandline complete -d | each { |cand|
        if $cand.kind == 'command' {
            let cmd_end = $cand.value
            | str index-of -r $cand.span.end.. ' '
            $cand.value | str substring 0..$cmd_end
            | str trim -r | split row ' ' | last
        } else {
            $cand.value
        }
    } | uniq | each { |word| 
        let capture = $word | parse --regex '^`(.*)`$'
        if ($capture | is-empty) {
            $word
        } else {
            $"'($capture.capture0.0)'"
        }
    } | str join "\0"
}
