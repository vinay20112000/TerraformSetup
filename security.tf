resource "aws_security_group" "mysg" {
    name = "terraform-SG"
    description = "It has all traffic"
    vpc_id = aws_vpc.myvpc.id

    ingress {
        from_port = 0
        to_port = 0
        cidr_blocks = ["0.0.0.0/0"]
        protocol = "-1"
    }
    eggress {
        from_port = 0
        to_port = 0
        cidr_blocks = ["0.0.0.0/0"]
        protocol = "-1"
    }
}
