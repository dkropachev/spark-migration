import glob
import os

from pyspark.sql import SparkSession
from pyspark.sql import functions as F


def main() -> None:
    table = os.environ.get("TABLE", "peoplecloud_realtime.profile")
    keyspace_override = os.environ.get("KEYSPACE", "peoplecloud_realtime")
    if "." in table:
        keyspace, table_name = table.split(".", 1)
    else:
        keyspace, table_name = keyspace_override, table

    tenant = os.environ.get("TENANTCODE", "tenant1")
    bucket_raw = os.environ.get("BUCKET_ID", "0")
    try:
        bucket = int(bucket_raw)
    except ValueError:
        bucket = 0

    pattern = os.environ.get("PARQUET_GLOB", "/opt/work/*.parquet")
    paths = sorted(glob.glob(pattern))
    if not paths:
        raise SystemExit(f"No parquet files found for pattern {pattern}")

    spark = SparkSession.builder.appName("scylla-parquet-load").getOrCreate()
    df = spark.read.parquet(*paths)

    if "profileId" in df.columns and "profileid" not in df.columns:
        df = df.withColumnRenamed("profileId", "profileid")
    if "tenantcode" not in df.columns:
        df = df.withColumn("tenantcode", F.lit(tenant))
    if "bucket_id" not in df.columns:
        df = df.withColumn("bucket_id", F.lit(bucket))

    payload = F.to_json(F.struct(*[F.col(c) for c in df.columns]))
    df = df.filter(F.col("profileid").isNotNull())
    df_to_write = df.select(
        "tenantcode",
        "bucket_id",
        "profileid",
        "firstName",
        "isActive",
        F.lit(False).alias("isOptedOut"),
        F.lit(False).alias("isOptedOutEmailChannel"),
        F.lit(False).alias("isOptedOutPhoneChannel"),
        F.lit(False).alias("isOptedOutPostalChannel"),
        F.lit(False).alias("isOptedOutSMSChannel"),
        "lastName",
        payload.alias("profile_data"),
        F.current_timestamp().alias("systemmodifiedtimestamp"),
    )

    df_to_write.write.format("org.apache.spark.sql.cassandra").mode("append").options(
        table=table_name, keyspace=keyspace
    ).save()
    print(f"Loaded {len(paths)} parquet files into {keyspace}.{table_name}")


if __name__ == "__main__":
    main()
