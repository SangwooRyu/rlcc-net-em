
build-train:
	docker build ./simulator --tag rlcc:train

build-test:
	docker build ./simulator --tag rlcc:test

train-3:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=3 -e RUN_MODE=train -e RANDOM_TRACE=true -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:train

train-5:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=5 -e RUN_MODE=train -e RANDOM_TRACE=true -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:train

train-7:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=7 -e RUN_MODE=train -e RANDOM_TRACE=true -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:train

test-stable-3:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=3 -e RUN_MODE=test -e TEST_DIR=stable -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-stable

test-stable-5:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=5 -e RUN_MODE=test -e TEST_DIR=stable -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-stable

test-stable-7:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=7 -e RUN_MODE=test -e TEST_DIR=stable -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-stable

test-mixed-3:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=3 -e RUN_MODE=test -e TEST_DIR=mixed -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-mixed

test-mixed-5:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=5 -e RUN_MODE=test -e TEST_DIR=mixed -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-mixed

test-mixed-7:
	docker service create --name load-test --restart-condition=none --cap-add=NET_ADMIN --mount type=bind,source=/dev/shm,destination=/dev/shm --replicas=7 -e RUN_MODE=test -e TEST_DIR=mixed -e TARGET_LOSS='0.0%' -e URL=https://141.223.181.223/test rlcc:test-mixed

clean:
	docker stop `docker ps -a -q`
	docker rm `docker ps -a -q`
	docker service rm `docker service ls -q`