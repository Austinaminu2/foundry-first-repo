// // SPX-License-Identifier: MIT
// pragma solidity ^0.8.30;

// contract LearnToEarn {
   
    
//     uint256 public totalLearners;
//     uint256 public totalCreators;
  
    

//     struct Course {
//         string title;
//         string description;
//         address creator;
//     }

//     struct Learner {
//         address learnerAddress;
//         uint256[] completedCourses;
//         bool isLearner;
//         uint256[] enrolledCourses; 
//     }

//     struct Creator {
//         address creatorAddress;
//         string creatorName;
//         bool isCreator;
//         uint256[] createdCourses;
//     }

//     mapping(address => Learner) public learners;
//     mapping(address => Creator) public creators;

//     // modifier onlyCreator() {
//     //     require(creators == msg.sender, "");
//     //     _;
//     // }

//     function registerLearner() public {

//         totalLearners += 1;
//         Learner memory newLearner = Learner({
//             learnerAddress: msg.sender,
//             completedCourses: new uint256[](0),
//             isLearner: true,
//             enrolledCourses: new uint256[](0)
//         });

        
//     }

//     function registerCreator() public {
//         totalCreators += 1;  

//         Creator memory newCreator = Creator({
//             creatorAddress: msg.sender,
//             creatorName: "Austin Aminu",
//             isCreator: true,
//             createdCourses: new uint256[](0)
//         });  
//     }

//     function getTotalLearners() public view returns (uint256) {
//         return totalLearners;
//     }

//     function getTotalCreators() public view returns (uint256) {
//         return totalLearners;
//     }

//     function signUpForCourse(address learnerId) public {
//         Learner storage learner = learners[learnerId];
//         require(learner.isLearner = true, "You are not a registered learner");
//         learner.enrolledCourses.push(1);

     
//     }

//     function completeCourse() public {
    
//         require(learners[msg.sender].isLearner, "You are not a registered learner");
//         require(learners[msg.sender].enrolledCourses.length > 0, "You have not enrolled in any courses");
//         learners[msg.sender].completedCourses.push(1);
//     }

//     function createCourse(address creator_) public {
//         Creator memory creator = creators[creator_];
//         require(creator.isCreator = true, "You are not a registered creator");
//         Course memory newCourse = Course({
//             title: "Cairo Basics",
//             description: "This is a course where we walk you through all the basics of cairo.",
//             creator: msg.sender
            
//         });
//     }



// }