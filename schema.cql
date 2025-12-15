CREATE KEYSPACE IF NOT EXISTS peoplecloud_realtime WITH replication = {'class': 'org.apache.cassandra.locator.NetworkTopologyStrategy', 'DC1': '3'} AND durable_writes = true AND tablets = {'enabled': true};

CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_profile_centric (
    tenantcode text,
    dataobject text,
    bucket_id int,
    customrowid text,
    custom_profile_centric_data text,
    "profileId" text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, dataobject, bucket_id), customrowid)
) WITH CLUSTERING ORDER BY (customrowid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_profile_centric_updates (
    tenantcode text,
    dataobject text,
    customrowid text,
    updateid timeuuid,
    profileid text,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, dataobject, customrowid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_profile_centric_updates_by_tenant_date (
    tenantcode text,
    date date,
    dataobject text,
    updateid timeuuid,
    customrowid text,
    profileid text,
    PRIMARY KEY ((tenantcode, date, dataobject), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_reference (
    tenantcode text,
    dataobject text,
    bucket_id int,
    customrowid text,
    custom_reference_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, dataobject, bucket_id), customrowid)
) WITH CLUSTERING ORDER BY (customrowid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_reference_updates (
    tenantcode text,
    dataobject text,
    customrowid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, dataobject, customrowid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.custom_reference_updates_by_tenant_date (
    tenantcode text,
    date date,
    dataobject text,
    updateid timeuuid,
    customrowid text,
    PRIMARY KEY ((tenantcode, date, dataobject), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.goldenprofile (
    tenantcode text,
    bucket_id int,
    goldenprofileid text,
    goldenprofile_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), goldenprofileid)
) WITH CLUSTERING ORDER BY (goldenprofileid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.goldenprofile_updates (
    tenantcode text,
    goldenprofileid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, goldenprofileid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.goldenprofile_updates_by_tenant_date (
    tenantcode text,
    date date,
    updateid timeuuid,
    goldenprofileid text,
    PRIMARY KEY ((tenantcode, date), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.job_execution_log (
    tenant_code text,
    data_object text,
    job_name text,
    job_details text,
    last_execution_time timestamp,
    PRIMARY KEY ((tenant_code, data_object), job_name)
) WITH CLUSTERING ORDER BY (job_name ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profile (
    tenantcode text,
    bucket_id int,
    profileid text,
    "firstName" text,
    "isActive" boolean,
    "isOptedOut" boolean,
    "isOptedOutEmailChannel" boolean,
    "isOptedOutPhoneChannel" boolean,
    "isOptedOutPostalChannel" boolean,
    "isOptedOutSMSChannel" boolean,
    "lastName" text,
    profile_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), profileid)
) WITH CLUSTERING ORDER BY (profileid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profile_updates (
    tenantcode text,
    profileid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, profileid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profile_updates_by_tenant_date (
    tenantcode text,
    date date,
    updateid timeuuid,
    profileid text,
    PRIMARY KEY ((tenantcode, date), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profilestd (
    tenantcode text,
    bucket_id int,
    profileid text,
    profilestd_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), profileid)
) WITH CLUSTERING ORDER BY (profileid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profilestd_updates (
    tenantcode text,
    profileid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, profileid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.profilestd_updates_by_tenant_date (
    tenantcode text,
    date date,
    updateid timeuuid,
    profileid text,
    PRIMARY KEY ((tenantcode, date), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospect (
    tenantcode text,
    bucket_id int,
    prospectid text,
    prospect_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), prospectid)
) WITH CLUSTERING ORDER BY (prospectid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospect_updates (
    tenantcode text,
    prospectid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, prospectid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospect_updates_by_tenant_date (
    tenantcode text,
    date date,
    updateid timeuuid,
    prospectid text,
    PRIMARY KEY ((tenantcode, date), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospectstd (
    tenantcode text,
    bucket_id int,
    prospectid text,
    prospectstd_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), prospectid)
) WITH CLUSTERING ORDER BY (prospectid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospectstd_updates (
    tenantcode text,
    prospectid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, prospectid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.prospectstd_updates_by_tenant_date (
    tenantcode text,
    date date,
    updateid timeuuid,
    prospectid text,
    PRIMARY KEY ((tenantcode, date), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.salesorder (
    tenantcode text,
    bucket_id int,
    salesorderid text,
    salesorder_data text,
    systemmodifiedtimestamp timestamp,
    PRIMARY KEY ((tenantcode, bucket_id), salesorderid)
) WITH CLUSTERING ORDER BY (salesorderid ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.salesorder_updates (
    tenantcode text,
    salesorderid text,
    updateid timeuuid,
    update_operation text,
    update_payload text,
    PRIMARY KEY ((tenantcode, salesorderid), updateid)
) WITH CLUSTERING ORDER BY (updateid DESC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};


CREATE TABLE IF NOT EXISTS peoplecloud_realtime.tenant_custom_schema_definition (
    tenantcode text,
    dataobject text,
    allowcomplexlogicalops boolean,
    arraykeymap map<text, text>,
    cardinality text,
    estimatedrowcount bigint,
    fields map<text, text>,
    istimeseries boolean,
    laststatsupdate timestamp,
    maxinmemoryrows int,
    maxprocessingtimeseconds int,
    preferredprocessingstrategy text,
    searchablefields set<text>,
    tableconfig text,
    tabletype text,
    PRIMARY KEY (tenantcode, dataobject)
) WITH CLUSTERING ORDER BY (dataobject ASC)
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'ALL'}
    AND comment = ''
    AND compaction = {'class': 'IncrementalCompactionStrategy'}
    AND compression = {'sstable_compression': 'ZstdWithDictsCompressor'}
    AND crc_check_chance = 1
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND speculative_retry = '99.0PERCENTILE'
    AND tombstone_gc = {'mode': 'timeout', 'propagation_delay_in_seconds': '3600'};
