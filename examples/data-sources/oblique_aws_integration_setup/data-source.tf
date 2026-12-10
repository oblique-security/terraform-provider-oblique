# Read what an AWS integration's IAM role is created with: Oblique's AWS
# principal, the external ID the role's trust policy requires, and the
# CloudFormation stack that creates the role from Oblique's template. Every
# AWS integration shares the one setup, so its name is always
# awsintegrationsetup.
data "oblique_aws_integration_setup" "this" {
  name = "awsintegrationsetup"
}

# With the AWS provider, create the role from Oblique's template:
#
#   resource "aws_cloudformation_stack" "oblique_role" {
#     name         = data.oblique_aws_integration_setup.this.stack_template.stack
#     template_url = data.oblique_aws_integration_setup.this.stack_template.template_uri
#     parameters   = data.oblique_aws_integration_setup.this.stack_template.parameters
#     # The template creates an IAM role with a custom name, which CloudFormation
#     # only does once the stack acknowledges this capability.
#     capabilities = ["CAPABILITY_NAMED_IAM"]
#   }
#
# To read every account of an organization, create the stack in its management
# account with the organization's root ID:
#
#   data "aws_organizations_organization" "this" {}
#
#   parameters = merge(
#     data.oblique_aws_integration_setup.this.stack_template.parameters,
#     {
#       OrganizationRootId = data.aws_organizations_organization.this.roots[0].id
#       RoleName           = "${data.oblique_aws_integration_setup.this.stack_template.parameters["RoleName"]}-Organization"
#     },
#   )
#
# Then connect it with an oblique_integration whose aws.role_arn is the
# stack's outputs["RoleArn"].

output "oblique_principal_arn" {
  value = data.oblique_aws_integration_setup.this.principal_arn
}

output "oblique_external_id" {
  value = data.oblique_aws_integration_setup.this.external_id
}
