var AWS = require("aws-sdk");
AWS.config.update({
  accessKeyId: process.env.AWS_Id,
  secretAccessKey: process.env.AWS_AccessKey,
  region: process.env.AWS_region,
});
