#!/bin/bash

echo "#ifndef __CONFIG_COMMON_H__" > Common/ConfigCommon.h
echo "#define __CONFIG_COMMON_H__" >> Common/ConfigCommon.h

echo " " >> Common/ConfigCommon.h

COMMIT_ID=$(git rev-parse HEAD)
echo ${COMMIT_ID}

COMMIT_SUB_ID=${COMMIT_ID:0:7} 
echo ${COMMIT_SUB_ID}

echo "#define COMMIT_ID \"${COMMIT_SUB_ID}\"" >> Common/ConfigCommon.h

echo " " >> Common/ConfigCommon.h
echo "#endif //__CONFIG_COMMON_H__" >> Common/ConfigCommon.h
echo " " >> Common/ConfigCommon.h





