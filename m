Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442594;
	b=iVVOMZAGMtqw/loxHR5T26qu55po0pL63+vCcQ7HVMgmrouAS/0zOPT2Fzr6f1rVQcwG
	 KQyLlghiJLWoAIruGMZsAd/FrNlwtICCgx57w+TcX8R7ncpp5iiebFNG2XbJBJuRV00na
	 xXLw+gpWXAk5Ot7lnSSUjqYigov5wyZUJsoOrybSQxnku6Pzxq8L3utQ7bhG08LMpgE20
	 EU1YbhZOZQ4whxGxIkYtGAeQ0hdViVnJwyvHLGNGCAU8ePqoAnQ2z5w9ah6+pQBWP0s2f
	 KzLCelbsbsLYZmqOyupPDTSg8249cx1KFYzsKuGONcnzlQVO3OwtzC52D0mALLCyNUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442594;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SCu82VOVqlvNyHQYBY0hlEGdA2xoh3+gb5KnpI/LQLQ=;
	b=OsaO11BVImeUrt+GK7T5u05R4PYXGdvFS3jx2d1SkNI3pgF0CeyoXgMtiEbNQC/7TF50
	 q8d6TFn++6BgXkKuAkk0eySf2PCcw6bohfK3PEFwhjXV39Pl5sm/M5VdcysRmhVf17YX1
	 2bEP8iBQbmmNYvy7RnsScCnrv9YERx+jpw4DGK2oLpBWpTA43O150gef48kIlGr9nwdhw
	 qiYgvOOacQaCx/Sjv3d34U6EiknPh9XWFRWBd1HJP2qJhS7qGxnTWRmfo9BzjsQQ+ih2s
	 lZCsjUmFRFCd1FQZ+vhg0UW9C/96JxDSJ+KeQnefIJiY7kFjiJOhJgXC0yATxpqPyHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh6Jf8uV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E99F606A31F;
	Mon, 28 Dec 2026 07:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh6Jf8uV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728451F000DA;
	Mon, 28 Dec 2026 07:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442593;
	bh=SCu82VOVqlvNyHQYBY0hlEGdA2xoh3+gb5KnpI/LQLQ=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=oh6Jf8uVOGH/jfee21LC2mXmscq8RtsARKe66XyaeDagQTkDGk4BSUpTYk5M9+ukZ
	 yVM9X22yS6So05cf4wy7Qxq2VR5gXAlozX83r7dxs8u8GSjMGcHLiMDsnBBKISeHqI
	 fxNZu4Bf8RnEuV3QbAbzsEXs3AvT1iGagdpZbI9Al/ElivG2od5we+1yr3gBBr2Mrh
	 /IgP8IJPIUbFzpKDtw6bE1OI6BFceEWxREnjK6f/cjhCW0xRfZj+fnTuAlg6UQ5XgJ
	 mHsz4/8LjDG4ebx/Btj1pZRuezUXDruN8W+fazEaWDb9rQwezbQobkf6ExMciwmk3R
	 EZa+JRnG+kBIw==
Message-ID: <27792451-41c1-403c-a679-250e49f7b278@kernel.org>
Date: Mon, 28 Dec 2026 16:23:11 +0900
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
Subject: Re: [PATCH 1/2] scsi: sd_zbc: always revalidate zones if depop
 support changes
To: sashiko-reviews@lists.linux.dev, linux-scsi@vger.kernel.org
References: <20261228063608.168096-1-dlemoal@kernel.org>
 <20261228063608.168096-2-dlemoal@kernel.org>
 <sashiko-outbox-290071@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <sashiko-outbox-290071@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 15:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] scsi: sd_zbc: blk_revalidate_disk_zones() never updates
>   nr_storage_elements
> - [Medium] scsi: sd_zbc: unsynchronized zone_info access races with
>   rescan and se_ops
> --
> 
> commit 7828ed76e9de4b2d74e7d460dac14d4e8e119cba
> Author: Damien Le Moal <dlemoal@kernel.org>
> 
> scsi: sd_zbc: always revalidate zones if depop support changes
> 
> This commit moves the depop support flags into struct zoned_disk_info and
> updates sd_zbc_revalidate_zones() to also trigger blk_revalidate_disk_zones()
> when storage element management support changes.
> 
>> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
>> index 42897cf4ffdbb..a06b8708aceb4 100644
>> --- a/drivers/scsi/sd_zbc.c
>> +++ b/drivers/scsi/sd_zbc.c
> 
> [ ... ]
> 
>> @@ -1039,6 +1038,47 @@ const struct blk_se_ops sd_zbc_se_ops = {
>>  	.restore_elements	= sd_zbc_restore_storage_elements,
>>  };
>>  
>> +static bool sd_zbc_need_revalidate_zones(struct scsi_disk *sdkp,
>> +					 bool *geometry_change)
>> +{
> 
> [ ... ]
> 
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
> Does blk_revalidate_disk_zones() actually update disk->nr_storage_elements?

I sent a block layer patch for that.

>> @@ -1047,38 +1087,22 @@ const struct blk_se_ops sd_zbc_se_ops = {
>>  int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
>>  {
> 
> [ ... ]
> 
>> -	if (sdkp->zone_info.zone_blocks == zone_blocks &&
>> -	    sdkp->zone_info.nr_zones == nr_zones &&
>> -	    disk->nr_zones == nr_zones &&
>> -	    !sdkp->depop_modify_zones_supported)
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
> Can concurrent sd_revalidate_disk() calls or storage element ioctls race on
> sdkp->early_zone_info and sdkp->zone_info here?

Yes. Revalidation being allowed to execute concurrently is really annoying...
Will rework this.

> 
> Callers of sd_revalidate_disk() such as cache_type_store(), sd_open(), and
> sd_rescan() share no common outer lock, and sd_revalidate_disk() drops
> q->limits_lock in queue_limits_commit_update_frozen() before calling
> sd_zbc_revalidate_zones().  Meanwhile, sd_zbc_check_depop_supported() updates
> early_zone_info.depop_* incrementally across sleeping scsi_report_opcode()
> calls:
> 
> CPU0                            CPU1
> sd_revalidate_disk()            sd_revalidate_disk()
>   queue_limits_commit_update_frozen()
>   sd_zbc_revalidate_zones()       sd_zbc_check_depop_supported()
>                                     early_zone_info.depop_... = ...
>                                     scsi_report_opcode() /* sleeps */
>     memcpy(&sdkp->zone_info,
>            &sdkp->early_zone_info,
>            ...)  <-- torn snapshot
> 
> When two sd_zbc_revalidate_zones() calls overlap, the unlocked memcpy() lets
> the second caller skip blk_revalidate_disk_zones() before the first finishes,
> and if the first fails its unlocked reset of sdkp->zone_info can wipe out a
> valid zone_info from a concurrent successful revalidation.
> 
> There is also a data race with sd_zbc_se_ops callbacks:
> sd_zbc_report_storage_elements() reads sdkp->zone_info.depop_report_supported
> without any lock, and sd_zbc_remove_storage_element() and
> sd_zbc_restore_storage_elements() read their flags under
> disk->zone_revalidate_mutex, while sd_zbc_revalidate_zones() modifies
> sdkp->zone_info outside that mutex.
> 


-- 
Damien Le Moal
Western Digital Research
