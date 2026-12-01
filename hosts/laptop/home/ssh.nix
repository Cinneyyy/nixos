_: {
    programs.ssh.settings = {
        "pi".IdentityFile = "~/.ssh/laptop-to-pi";
        "pi.colin.monster".IdentityFile = "~/.ssh/laptop-to-pi";
    };
}
