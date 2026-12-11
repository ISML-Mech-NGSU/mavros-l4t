#!/bin/bash
set -e

# ROS 2 環境をソース
source /opt/ros/humble/setup.bash

# 環境変数から取得。指定がなければデフォルト値（ASV1 の設定）
# GCS（MAVProxy）の IP アドレスとポート番号
GCS_IP=${GCS_IP:-192.168.11.21}
GCS_PORT=${GCS_PORT:-14551}
# 接続先フライトコントローラーの MAVLink システムID（ArduPilot の MAV_SYSID と合わせる）
TGT_SYSTEM=${TGT_SYSTEM:-1}
# ROS 名前空間（例 /asv1 → トピックは /asv1/mavros/...）
ROS_NAMESPACE=${ROS_NAMESPACE:-/asv1}

# MAVROS 起動
# system_id は機体と同じ値にし、コンパニオンコンピュータ（component 191）として名乗る
ros2 run mavros mavros_node --ros-args \
   -r __ns:=${ROS_NAMESPACE} \
   -p fcu_url:="/dev/ttyACM0:57600" \
   -p gcs_url:="udp://0.0.0.0:${GCS_PORT}@${GCS_IP}:${GCS_PORT}" \
   -p tgt_system:=${TGT_SYSTEM} \
   -p system_id:=${TGT_SYSTEM}
