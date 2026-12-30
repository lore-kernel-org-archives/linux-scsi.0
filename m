Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603298;
	b=CFIPzuOvoTdTWMt0SpWP2iJhEw9VvbU3xf+TXGAG4t6COb15JuRE8Yn76zgEBbXVAL1k
	 0EwFKisbIi5IH938bfOeHeqGQMECANA/zwOTBj0qLqfDi+0d0cnme1TxCfATy0T/eVvqQ
	 zWPT9h+eYiZWZ5++e8AVihBcmBpNFUM9xN2LPBsIVralJAtz5UsrVpNqDUgLZcygTsfSp
	 luAyg43ou8PUIptiuNTqKf8hktclJav+DyRwzJFnLX8DRe+ULkLOVwXRClv/0R7SvqFQW
	 hr6YtkR9E+We0k4iJRBYwzaYToBDUP42F2Sq4HoMz5/DcMr/EtS03JYk6Q7jSbi8h3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603298;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WBAru/AU8ix0iACYGUsFa9TEVr2geVmZa7w0e6FSaTk=;
	b=RTaHjy8bxffaxmhevl3CSEVpK9MdtVHzgULkylwl/sKS4tF/phGtVawpYUw1Feq8EouF
	 R162iLjCvYMV3bBBXsHUSxO3gDl3+TsjiZ59chlt9SQmGmaN1tt1W0P7D+2KyMt2yM3qa
	 LmiokhE9kretEJ2ZR43tXTmlgcCQ7gAGEZJWK5pLfalEic28TP8439hCDNxY37cHfFjK+
	 LODQcNnuCf3/rEyfWh5eLuoWNp94pmPAO6iCCo0scqYXT4bLwunzXSkCd78pdBlJe79h2
	 d9HtWi7wWB9orKuVrAyW+JFgGAUPJgk2xHtUPmZtGUWFlQQf1HKuqP+swhJUOrStdaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NbSzuwl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E415606A31F;
	Wed, 30 Dec 2026 04:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbSzuwl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C511F000DA;
	Wed, 30 Dec 2026 04:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798603298;
	bh=WBAru/AU8ix0iACYGUsFa9TEVr2geVmZa7w0e6FSaTk=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=NbSzuwl/qG9PMbsF3ZVS5H54f2O/Zq4MI8n7/3zCTKJKrUnXTUx2/qmhzGZ0CUzKc
	 OJJyLn8pY5KDqXPqAscQjeDAtkMZ0iHYprJR8CygXaT/229Zxmi3fhm3tYX06eN4rJ
	 ZiGUN9ZkT8mZ2S0HTvwfdoH6cX+hSY5Yw+MyX1wtYDohTAQ+ZXyvv2JETk3LzZVVm8
	 xhIWGgW4kHHo2bpRcru9EEotHWN7a3AVZMUbUoRkAVjb8J3je7trbSaWM+kIYA1VXu
	 ExJ7xz+xIP/2Jol+ER8xjj+jC84At6Qoj+G9plIOC6/43/oRHfaCG5h6F/+0ZveHVS
	 o1iJTWuym7tpw==
Message-ID: <518da215-f979-4bf7-8e98-dad265fb3fd6@kernel.org>
Date: Wed, 30 Dec 2026 13:01:36 +0900
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] scsi: sd_zbc: always revalidate zones if depop
 support changes
To: sashiko-reviews@lists.linux.dev, linux-scsi@vger.kernel.org
References: <20261230021359.617093-1-dlemoal@kernel.org>
 <20261230021359.617093-5-dlemoal@kernel.org>
 <sashiko-outbox-292254@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <sashiko-outbox-292254@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 11:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] scsi: sd_zbc: blk_revalidate_disk_zones() does not update
>   nr_storage_elements
> - [Medium] scsi: sd_zbc: unsynchronized memcpy() of sdkp->zone_info
>   races with readers
> --
> 
> commit 6264d04bed3f31ca2bab8a28dd669823abffa080
> Author: Damien Le Moal <dlemoal@kernel.org>
> 
> scsi: sd_zbc: always revalidate zones if depop support changes
> 
> This commit moves the depop support flags from struct scsi_disk into
> struct zoned_disk_info and refactors sd_zbc_revalidate_zones() to trigger
> blk_revalidate_disk_zones() whenever storage element management support
> changes.
> 
>> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
>> index 42897cf4ffdbb..3ee4bf8ab1543 100644
>> --- a/drivers/scsi/sd_zbc.c
>> +++ b/drivers/scsi/sd_zbc.c
> 
> [ ... ]
> 
>> +static bool sd_zbc_need_revalidate_zones(struct scsi_disk *sdkp,
>> +					 bool *geometry_change)
>> +{
> [ ... ]
>> +	/*
>> +	 * If there was a change in the depop feature support, revalidate so
>> +	 * that the block layer can adjust the support exposure.
>> +	 */
>> +	if (sdkp->zone_info.depop_report_supported !=
>> +	    sdkp->early_zone_info.depop_report_supported ||
>> +	    sdkp->zone_info.depop_modify_zones_supported !=
>> +	    sdkp->early_zone_info.depop_modify_zones_supported ||
>> +	    sdkp->zone_info.depop_restore_supported !=
>> +	    sdkp->early_zone_info.depop_restore_supported)
>> +		return true;
> 
> [Severity: Medium]
> Does blk_revalidate_disk_zones() actually update the block layer's storage
> element support exposure?
> 
> disk_revalidate_zones() never calls disk_init_storage_element_mgmt() or
> updates disk->nr_storage_elements; disk_init_storage_element_mgmt() is
> only invoked once during initial disk registration in __add_disk().
> 
> If depop support is enabled at runtime (for example after a firmware
> update), disk->nr_storage_elements remains 0 and
> blk_ioctl_zone_storage_elements() continues returning -ENOTTY.  If support
> is disabled at runtime, disk->nr_storage_elements stays stale and
> non-zero, so report queries with elements == NULL return the stale count
> and remove/restore ioctls still flush, truncate cached data, and drop zone
> write plugs before failing in se_ops with -EOPNOTSUPP.
> 
> [ ... ]
> 
>>  int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
>>  {
> [ ... ]
>> +	if (!sd_zbc_need_revalidate_zones(sdkp, &print_zones))
>>  		return 0;
>>  
>> -	print_zones =
>> -		sdkp->zone_info.zone_blocks != zone_blocks ||
>> -		sdkp->zone_info.nr_zones != nr_zones ||
>> -		disk->nr_zones != nr_zones;
>> -
>> -	sdkp->zone_info.zone_blocks = zone_blocks;
>> -	sdkp->zone_info.nr_zones = nr_zones;
>> +	memcpy(&sdkp->zone_info, &sdkp->early_zone_info,
>> +	       sizeof(sdkp->zone_info));
>>  
>>  	flags = memalloc_noio_save();
>>  	ret = blk_revalidate_disk_zones(disk);
> 
> [Severity: Medium]
> Can this memcpy() into sdkp->zone_info race with concurrent readers?
> 
> sd_zbc_revalidate_zones() holds only sdkp->revalidate_lock with the queue
> unfrozen, and overwrites sdkp->zone_info before
> blk_revalidate_disk_zones() acquires disk->zone_revalidate_mutex:
> 
> CPU0                              CPU1
> bdev_remove_storage_element()
>   lock(zone_revalidate_mutex)
>   sd_zbc_remove_storage_element()
>     ...
>                                   sd_revalidate_disk()
>                                     lock(revalidate_lock)
>                                     sd_zbc_read_zones() fails
>                                       memset(&early_zone_info, 0, ...)
>                                     sd_zbc_revalidate_zones()
>                                       memcpy(&zone_info,
>                                              &early_zone_info, ...)
>     sd_zbc_parse_storage_element()
>       sd_zbc_zone_sectors()       <-- data race, sees zone_blocks == 0
>                                       blk_revalidate_disk_zones()
>                                         lock(zone_revalidate_mutex)
> 
> With the new memset() of early_zone_info on error in sd_zbc_read_zones(),
> a failing revalidation during an in-progress removal or restoration
> immediately zeroes sdkp->zone_info before blocking on
> disk->zone_revalidate_mutex.  Concurrent sd_zbc_parse_storage_element()
> calls then see zone_sectors == 0 and report element->nr_zones = 0, while
> lockless readers in sd_zbc_cmnd_checks() fail zone management commands
> with BLK_STS_IOERR.
> 
> Even on non-error revalidations, the unsynchronized memcpy() races with
> lockless readers in sd_zbc_report_storage_elements() and
> sd_zbc_cmnd_checks(), and exposes unvalidated depop flags if
> blk_revalidate_disk_zones() subsequently fails.

A revalidation failure is "game over": disk capacity is dropped to 0 and nothing
will work anyway. So exposing unvalidated fields is not a big issue. Everything
can be corrected with a subsequent rescan/revalidation (assuming that does not
fail again).

-- 
Damien Le Moal
Western Digital Research
