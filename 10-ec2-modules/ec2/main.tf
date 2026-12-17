resource aws_instance "roboshop"{
    ami = data.aws_ami.joindevops.id
    instance_type = var.instance-type

    tags = {
        Name = "${var.project}-${var.environment}"
    }
    }