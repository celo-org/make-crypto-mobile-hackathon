const { ethers } = require('ethers');

const DISPATCH_EVENT_TOPIC = ethers.utils.id('Dispatch(bytes32,uint256,bytes32,bytes)');

async function monitorOptics(rpcUrl, contractAddress) {
  const provider = new ethers.providers.JsonRpcProvider(rpcUrl);
  const filter = { address: contractAddress, topics: [DISPATCH_EVENT_TOPIC] };
  
  provider.on(filter, (log) => {
    console.log(`New Optics message dispatched at block ${log.blockNumber}`);
  });
  
  console.log(`Listening to Optics Home contract at ${contractAddress}...`);
}

const CELO_RPC = process.env.CELO_RPC || 'https://forno.celo.org';
const OPTICS_HOME = process.env.OPTICS_HOME || '0x0000000000000000000000000000000000000000';

monitorOptics(CELO_RPC, OPTICS_HOME).catch(console.error);
