import {ethers} from "hardhat"
import "@nomicfoundation/hardhat-ethers";

import hre from "hardhat"

export  async function main(){
     try {
        const data = await hre.ethers.getContractFactory("CrowdFunding");
        const crowdFunding = await data.deploy();
        await crowdFunding.waitForDeployment();

        console.log(`The contract is deployed to : ${crowdFunding.getAddress}`)
        
    
        
     }catch (error){
        console.log(error);
        process.exitCode = 1;
     }
}