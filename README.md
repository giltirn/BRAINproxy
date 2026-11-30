Set up a proxy and ssh-tunnel connection to BNL BRAIN

## Requirements

 - Standard Linux environment containing `ssh` `curl` 
 - A conda environment with package `mitmproxy` installed
 - An SDCC account with an ssh key registered with SDCC (cf. [SDCC documentation](https://docs.sdcc.bnl.gov/access/ssh/))

## Usage
Start an ssh-agent session if not already running

    $ eval `ssh-agent`
    $ ssh-add
then enter your password at the prompt.
#### Start the tunnel/proxy
    $ bash run.sh <your_sdcc_username>
#### Check the tunnel connection is live (optional)

    $ bash check_tunnel.sh <your_sdcc_username>
Example output on success:

    Master running (pid=2245926)
 And failure:

    Control socket connect(/home/ckelly/bnl_proxy/tunnel.sock): No such file or directory
#### Check you can talk to BRAIN services (optional)

    export BRAIN_KEY=<your_BRAIN_access_token>
    bash test_connection.sh
which will output a list of models if successful.

#### Close the tunnel/proxy

    bash close.sh <your_sdcc_username>