$SPARK_HOME/bin/spark-submit \
    --master $SPARK_MASTER \
    --conf spark.driver.memory=8G \
    --conf spark.executor.instances=1 \
    --conf spark.executor.cores=8 \
    --conf spark.cores.max=8 \
    --conf spark.executor.memory=16g \
    --conf spark.memory.offHeap.enabled=true \
    --conf spark.memory.offHeap.size=16g \
    --conf spark.eventLog.enabled=true \
    --jars $COMET_JAR \
    --driver-class-path $COMET_JAR \
    --conf spark.driver.extraClassPath=$COMET_JAR \
    --conf spark.executor.extraClassPath=$COMET_JAR \
    --conf spark.plugins=org.apache.spark.CometPlugin \
    --conf spark.shuffle.manager=org.apache.spark.sql.comet.execution.shuffle.CometShuffleManager \
    --conf spark.comet.enabled=true \
    --conf spark.comet.exec.shuffle.enableFastEncoding=true \
    --conf spark.comet.exec.shuffle.fallbackToColumnar=true \
    --conf spark.comet.exec.replaceSortMergeJoin=true \
    --conf spark.comet.cast.allowIncompatible=true \
    --conf spark.comet.tracing.enabled=true \
    --conf spark.comet.scan.enabled=true \
    --conf spark.comet.exec.enabled=true \
    /home/seoyoung/datafusion-comet/datafusion-benchmarks/runners/datafusion-comet/tpcbench.py \
    --benchmark tpch \
    --data /home/seoyoung/datafusion-comet/benchmarks/sf100 \
    --queries /home/seoyoung/datafusion-comet/datafusion-benchmarks/tpch/queries \
    --output out \
    --num_queries 1 \
    --iterations 1

# Comet will perform native-scan for parquet files
# spark.comet.scan.enabled default true
# spark.comet.exec.enabled default true
# spark.comet.explainFallback.enabled=true I added tihs 근데 이 스크립트에만 추가함.,, 

#    --conf spark.sql.adaptive.enabled=false \ I added
# 172
# Code Generated in 137???
# --conf spark.comet.scan.impl=native_datafusion \