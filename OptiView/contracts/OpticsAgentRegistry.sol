// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/**
 * @title OpticsAgentRegistry
 * @dev A lightweight on-chain registry for Optics agents to send gas-efficient heartbeats.
 * This supports the OptiView Agent Health Dashboard for the Interoperability Track.
 */
contract OpticsAgentRegistry {
    struct Agent {
        address owner;
        string agentType; // 'watcher', 'relayer', 'processor'
        uint256 lastHeartbeat;
        bool isActive;
    }

    mapping(address => Agent) public agents;
    address[] public agentList;
    address public admin;

    event AgentRegistered(address indexed agent, string agentType);
    event HeartbeatUpdated(address indexed agent, uint256 timestamp);
    event AgentDeactivated(address indexed agent);

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "OpticsAgentRegistry: caller is not the admin");
        _;
    }

    modifier onlyRegistered() {
        require(agents[msg.sender].owner != address(0), "OpticsAgentRegistry: agent not registered");
        _;
    }

    /**
     * @notice Registers a new Optics agent to the monitoring registry.
     * @param _agentType The role of the agent (e.g., watcher, relayer, processor)
     */
    function registerAgent(string calldata _agentType) external {
        require(agents[msg.sender].owner == address(0), "OpticsAgentRegistry: agent already registered");
        require(bytes(_agentType).length > 0, "OpticsAgentRegistry: agent type cannot be empty");
        
        agents[msg.sender] = Agent({
            owner: msg.sender,
            agentType: _agentType,
            lastHeartbeat: block.timestamp,
            isActive: true
        });
        
        agentList.push(msg.sender);
        emit AgentRegistered(msg.sender, _agentType);
    }

    /**
     * @notice Updates the heartbeat timestamp for the calling agent.
     * @dev Called periodically by off-chain monitoring scripts to prove liveness.
     */
    function sendHeartbeat() external onlyRegistered {
        agents[msg.sender].lastHeartbeat = block.timestamp;
        emit HeartbeatUpdated(msg.sender, block.timestamp);
    }

    /**
     * @notice Allows an agent owner to voluntarily deactivate their agent.
     */
    function deactivateAgent() external onlyRegistered {
        agents[msg.sender].isActive = false;
        emit AgentDeactivated(msg.sender);
    }

    /**
     * @notice Returns the total number of registered agents.
     */
    function getAgentCount() external view returns (uint256) {
        return agentList.length;
    }

    /**
     * @notice Returns the details of a specific agent by index.
     */
    function getAgentByIndex(uint256 index) external view returns (address owner, string memory agentType, uint256 lastHeartbeat, bool isActive) {
        require(index < agentList.length, "OpticsAgentRegistry: index out of bounds");
        address agentAddr = agentList[index];
        Agent memory agent = agents[agentAddr];
        return (agent.owner, agent.agentType, agent.lastHeartbeat, agent.isActive);
    }
}
