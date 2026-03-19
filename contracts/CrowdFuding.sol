// SPDX-License-Identifier: MIT 
//SPDX-license-Identifier: MIT

pragma solidity ^0.8.9;

contract CrowdFunding{
    struct Campaign {
        address owner;
        string title;
        string description;
        uint256 target;
        uint256 deadline;
        uint256 amountCollected;
        address[] donors;
       uint256[] donations;
    }

    mapping(uint256 =>  Campaign) public Campaigns;
    uint256 public numberOfCampaigns = 0 ;

    function createCampaign(string memory _title , string memory _description , address _owner , uint256 _target , uint256 _deadline  ) public returns (uint256) {
                
                Campaign storage campaign = Campaigns[numberOfCampaigns];
                require(campaign.deadline < block.timestamp , "The deadline should not be smaller than the timestamp");

                campaign.owner = _owner;
                campaign.title = _title;
                campaign.description = _description;
                campaign.target = _target;
                campaign.deadline = _deadline;
                campaign.amountCollected = 0;
                numberOfCampaigns++;
    }

    function donateToCampaigns(uint256 _id) public payable {
        uint256 _amount = msg.value;

        Campaign storage campaign = Campaigns[_id];
        campaign.donors.push(msg.sender);
        campaign.donations.push(_amount);

 (bool sent,) = payable(campaign.owner).call{value : _amount}("");

 if(sent){
    campaign.amountCollected += _amount;
 }
    } 

    function getDonators(uint256 _id) public view returns (address[] memory , uint256[] memory){
        return (Campaigns[_id].donors , Campaigns[_id].donations);
    }

    function getAllCampaigns () public view returns (Campaign[] memory){
        Campaign[] memory allCampaigns = new Campaign[](numberOfCampaigns);

        for (uint256 i = 0; i < numberOfCampaigns; i++) {
            Campaign storage items =  Campaigns[i];

            allCampaigns[i] = items;
        }
        return allCampaigns;
    }
    


}
