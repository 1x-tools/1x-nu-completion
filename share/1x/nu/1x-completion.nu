const src = path self 1x-completion-bash.nu; source $src;

def "main _completion" [--install] {
    let ppid = ps | where pid == $nu.pid | get 0.ppid
    let shell = ps | where pid == $ppid | get 0.name
    match $shell {
        'bash' => (
            main _completion bash --install=$install
        )
        _ => (print -e $"($shell) completion not supported"; exit 1)
    }
}
