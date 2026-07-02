## HOLOSWARM interface

This repo contains the configuration to interact with the drone swarm.

The public image in the DockerHub repo (``matbii/mrs-holoswarm``) contains MRS system, built packages, scripts, and default configuration (see [holoswarm](https://github.com/matias-v441/holoswarm)).

We provide the following compose stacks:
- **Ground station** (`stacks/ground`) which receives already assigned tasks and sends planned paths to UAVs. It exposes a REST API (see [client](https://github.com/matias-v441/holoswarm-client) to test it).
- **UAV** (`stacks/uav`) for starting multiple UAVs, which generate and track trajectories based on received paths. 
- **Simulator** (`stacks/mrs-sim`)

### Usage
 - We propose to use Portainer for managing the sessions. Start the server in `portainer/compose.yaml` and connect to it on the HTTPS port `9443`.

### Configuration
- Make sure to register new UAVs in the `config/network_config.yaml` and `config/simulator.yaml`.
- Disable `handle_takeoff` to let the drones take off on-demand.
