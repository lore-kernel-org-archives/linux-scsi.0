Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582192;
	b=WGfKUGqUaXWEnzlY0bzY5R6OIySqCcwtBmlw1mse91+vxPLH5Kyuh0+6CA1RcN/HzzDr
	 Dph7B0R9wcTZpn7u5H/uCHkGGdlGq5TKZUey1s2WesDZgMudFCBd8R/5WFvqea7yfDdt9
	 oe7qPBj+2lEJbmvdR7//h68fcEeYhc6oe36nZdcbk5cBgq7ojojGkO1tuj/4WQ4z8C3Ii
	 iBQja3qVE777xhmVVg3a6RNg6G7xwzpFjg13eqVeQda4tzJmAtzU+J2DgSbKXd3DHzjPK
	 FPwkvQt8yUEjZmCJC5Dz0CEHEP/ozNwegSfRpORJSPwcc1pwjEpK1yUhJglKu+M4M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582192;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DsoqgJ/ldRDFRBqZ8Q4IF+uv4y+9GUv6U4/KOA4A17U=;
	b=owhlVtURTUlkEhjIPsPSiS1LXkaeDe8nawORSWRjLAfYzHDVfcsQqV7xpHzdISqBQgOp
	 bzfChURKS3CFndvPuDIiNP8FIfqQmbU6ccgMiQfaoFEZVKz6fY6X/zgJpP4biXh1v/dp9
	 DvmfsFb95I12761pU6E1AL7Fm+tpFW9YLtTfriqCb3KPs7xktNzNe5S9nXyGu+l3LnazA
	 kH7/zyRjpxQY+qQ9nNFtQ02AFuvK/8wFE4UoQMBVTxrkY2Dnam40daeqg0D1Aord7PSu2
	 7++EysRoUn6gK7RuEOPR26eQNaHUeD7WUcxUgk64My2G/N/8ZHrGMLaU2b/D3PSgrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C1q0OFxD;
	arc=none smtp.remote-ip=95.215.58.118
Received: from mta1.migadu.com (out-118.mta1.migadu.com [95.215.58.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F80606A322
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 18:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C1q0OFxD
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9dUXNGolsXH46OMGQ3t9zY4dmFGcBA+ShxiErC1N1SI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796582190; v=1; x=1797186990;
 b=C1q0OFxD3q/5BGzr290qRBJcCOACEqZNgSQlWWCY6ebRF1Kj0JJYBhVzQBkGlb6PooZsu3vb
 ooT8M3Kf5BcxD2sItePJ9jKBad9Q4TkQz6ysWDsUbeAnsTbcW/WXn5oe6uth/tcHWheXXblIBoy
 yiD6m75ks9huvPCq/PBIqbbo=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 059f00ea72fb7859;
	Sun, 06 Dec 2026 18:36:29 +0000
X-Mizu-Trace-ID: 059f00ea72fb7859
X-Migadu-Flow: FLOW_OUT
Message-ID: <509832ef-2f3a-41e8-acf7-7dbb5e96d47b@linux.dev>
Date: Sun, 6 Dec 2026 18:36:29 +0000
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
Subject: Re: [PATCH v9 20/29] scsi-multipath: provide callbacks for path state
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-21-john.garry@linux.dev>
 <sashiko-outbox-204050@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204050@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] scsi: scsi_multipath: scsi_mpath_available_path() ignores
>    sdev->access_state
> - [Medium] scsi: scsi_multipath: mpath_device access_state never updated

All these will be improved when ALUA support is added. Currently we 
assume everything is optimised.

EOM

> --
> 
> commit 6f83cc4eccb483172140b55837b87755b4421b91
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: provide callbacks for path state
> 
> This commit implements the .is_disabled, .is_optimized, and .available_path
> multipath callbacks for SCSI multipath devices using sdev_state and
> access_state.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 4c965650c2bd3..2f47c39d82936 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -298,7 +298,56 @@ static struct bio *scsi_mpath_clone_bio(struct bio *bio)
>>   	return clone;
>>   }
>>   
>> +static bool scsi_mpath_is_disabled(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	unsigned char access_state = READ_ONCE(sdev->access_state) &
>> +					SCSI_ACCESS_STATE_MASK;
>> +
>> +	if (READ_ONCE(sdev->sdev_state) != SDEV_RUNNING)
>> +		return true;
>> +
>> +	if (access_state == SCSI_ACCESS_STATE_OPTIMAL ||
>> +	    access_state == SCSI_ACCESS_STATE_ACTIVE)
>> +		return false;
>> +
>> +	return true;
>> +}
>> +
>> +static bool scsi_mpath_is_optimized(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	unsigned char access_state = READ_ONCE(sdev->access_state) &
>> +					SCSI_ACCESS_STATE_MASK;
>> +
>> +	if (READ_ONCE(sdev->sdev_state) != SDEV_RUNNING)
>> +		return false;
>> +
>> +	return access_state == SCSI_ACCESS_STATE_OPTIMAL;
>> +}
> 
> [Severity: Medium]
> Does scsi_mpath_is_optimized() disagree with mpath_device->access_state for
> active/non-optimized paths?
> 
> scsi_multipath_sdev_init() initializes mpath_device->access_state to
> MPATH_STATE_OPTIMIZED, and nothing updates it when sdev->access_state
> changes:
> 
> lib/multipath.c:__mpath_find_path() {
> 	...
> 		switch(mpath_device->access_state) {
> 		case MPATH_STATE_OPTIMIZED:
> 		    if (distance < found_distance) {
> 			    found_distance = distance;
> 			    found = mpath_device;
> 		    }
> 		    break;
> 		case MPATH_STATE_NONOPTIMIZED:
> 	...
> }
> 
> Because __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() select paths using mpath_device->access_state
> rather than mpdt->is_optimized(), an active/non-optimized path is still
> treated as optimized during path selection.  Under the NUMA policy,
> mpath_numa_path() then checks scsi_mpath_is_optimized() on every bio, sees
> false, and calls __mpath_find_path() to rescan dev_list and pick the same
> non-optimized path again on every I/O.
> 
>> +
>> +static bool scsi_mpath_available_path(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	enum scsi_device_state sdev_state = READ_ONCE(sdev->sdev_state);
>> +
>> +	if (sdev_state == SDEV_RUNNING || sdev_state == SDEV_QUIESCE ||
>> +	    sdev_state == SDEV_BLOCK || sdev_state == SDEV_CREATED_BLOCK)
>> +		return true;
>> +
>> +	return false;
>> +}
> 
> [Severity: High]
> Should scsi_mpath_available_path() also check sdev->access_state?
> 
> When all paths are in SDEV_RUNNING with an unusable ALUA state such as
> standby, unavailable, or offline, scsi_mpath_is_disabled() returns true for
> every path and mpath_find_path() returns NULL.  Because
> scsi_mpath_available_path() still returns true for any SDEV_RUNNING device,
> mpath_bdev_submit_bio() queues bios onto mpath_head->requeue_list instead
> of failing them with bio_io_error(), leaving I/O stuck on requeue_list.
> 

