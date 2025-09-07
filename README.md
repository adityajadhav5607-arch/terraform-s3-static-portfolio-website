Automated Portfolio Website with Terraform and AWS

This project automates the deployment of a static personal portfolio website using Terraform to manage Infrastructure as Code (IaC) on Amazon Web Services (AWS).

Live Demo: [https://d3s9a1aare36rd.cloudfront.net/](https://d3s9a1aare36rd.cloudfront.net/)

\---

Architecture Overview

The infrastructure is defined entirely in Terraform and uses the following AWS services:  
AWS S3 (Simple Storage Service):\*\* Used to store the static website content, including the \`index.html\`, \`resume.pdf\`, and image files.

AWS CloudFront: Acts as the Content Delivery Network (CDN) to distribute the website globally, providing low-latency access and a secure connection via HTTPS.

Terraform: The IaC tool used to provision, modify, and version the entire cloud infrastructure in a repeatable and predictable way.

Architecture Diagram Here's a visual representation of the application's architecture:  
[https://photos.app.goo.gl/fh9VsLNEzf22LCmT6](https://photos.app.goo.gl/fh9VsLNEzf22LCmT6)

\---

Known Issues & Manual Steps

During the initial deployment, The initial Terraform configuration did not correctly link the OAI to the CloudFront distribution's S3 origin, and the S3 bucket was made public through the AWS Management Console to allow CloudFront to access the content.

\*\*Proper Solution:\*\* The long-term fix is to update the Terraform code to restrict S3 bucket access to only the CloudFront OAI.

Contact Feel free to connect with me:

LinkedIn: [https://www.linkedin.com/in/aditya-jadhav-68190a254/](https://www.linkedin.com/in/aditya-jadhav-68190a254/) Email: adityajadhav5607@gmail.com  
