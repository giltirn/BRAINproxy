HOST = "inference0-api.sdcc.bnl.gov"

def server_connect(data):
    # Connect through the existing SSH tunnel.
    data.server.address = ("127.0.0.2", 8443)

    # Preserve the real hostname for TLS SNI and verification.
    data.server.sni = HOST

def requestheaders(flow):
    flow.request.headers["Host"] = HOST

def responseheaders(flow):
    # Forward model output immediately, without buffering.
    flow.response.stream = True
