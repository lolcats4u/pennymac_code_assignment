#!/bin/bash
IFS=',' 
creds=$(tail -n 1 $1)
read AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY <<<$creds