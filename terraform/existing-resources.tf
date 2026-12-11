data "aws_connect_contact_flow" "vp_hotel" {
  instance_id = data.aws_connect_instance.existing.id
  name        = "VP_Hotel"
}
data "aws_api_gateway_rest_api" "vp_hotel" {
  name = "VP_hotel-connect-api"
}
data "aws_connect_instance" "existing" {
  instance_id = var.connect_instance_id
}