Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580487;
	b=WcJZGHbBoU2KtOmQUxIhmEkQb6YzdtNo/4TAjHzZHOi+j0yAWV+inzEvkDHF9jqSfyB5
	 vJbxcu3WdJrCss79ykqV98vjpntHUrFK95HXeYXs/MsRPJSqEdMiSySkrYPLx2ICtwSRM
	 Ntus2wcVnt+asXN1Uh4R/bes6cR5zsnR6aQwdAmL4aZRc6bTgFy80cEF76FJwsUCr3KAU
	 amLMPNMY+q/YN3gkmHmPHYlbzzGEZ1homKaeym9SRzjMtrvTILj4+Y90JQ1lpzbrwDB8D
	 rhgPBvo1c9qiz5RVm3Nv1kuUdQ958G8aB86LF+SZRZPjJZ7W91tr2REcJ3p94s+z22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580487;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Gazphe/PImmTNSB1595WAiwpIg6lDNEiXV7/0ZyICg=;
	b=m4aPoaLTakDRYkFC/CKNYADukiRcqCwmHEVBRI6hLL9DS4SQuYNgPHee3uSpedkICJOZ
	 5XMY5LtobIQG+/AIpWKtwzhkryMZ3k2lGpgyPas81+2eX/AIpdDSGJeHxBHwa3b9qRkho
	 fhrBZTj67HXBp0JCkapT0oa9B9hDVmZbdBJmO4exDbFDcO0/CDcwufCvZSVEGx6Ky2lQ0
	 73OLoVnLhOdTqHLQ5RfYIO1wNo5NCxra3iUnTjGeS3Bx88X92HZGORC/HgKPtCN6PO7Cc
	 dKx7hYBlw5M3JZVqtaPtPiTWnXhh2BvHKA3w89cLidNdShM+eMAPIIeAQL39Hdi1cRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b1SSf++i;
	arc=none smtp.remote-ip=91.218.175.35
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D97606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 18:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b1SSf++i
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aDSAy4xl7mHgRZZLEkqTjakL/lIZmmvixL4NE5iFhQI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580484; v=1; x=1797185284;
 b=b1SSf++it9K1JDEztMm9MgV8mmJe++rdD3hRYgvgKcLPbVj+LIVilv9UpC6bWctjYbDEQP+h
 5Keh7KxicnuxkLlpBHEio/H0sKCBDWgq8juFDQb1wNoTf69lvdkmisZQH+Gfavuynv1pJ4moZCX
 xXaw7Gt+dT12aGo7K3lSgtuY=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f4c488507ad829dd;
	Sun, 06 Dec 2026 18:08:04 +0000
X-Mizu-Trace-ID: f4c488507ad829dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b30981b-10b4-4614-bccf-ccb0fc79d8ab@linux.dev>
Date: Sun, 6 Dec 2026 18:08:03 +0000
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
Subject: Re: [PATCH v9 12/29] scsi-multipath: introduce basic SCSI device
 support
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-13-john.garry@linux.dev>
 <sashiko-outbox-204045@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204045@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] scsi: CONFIG_SCSI_MULTIPATH depends on SCSI_MOD instead of SCSI
> - [Low] scsi: duplicate MODULE_DESCRIPTION and MODULE_LICENSE in
>    scsi_multipath.c
> - [Low] scsi-multipath: off-by-one truncation check in
>    scsi_mpath_unique_lun_id()
> --
> 
> commit 006413118882829d81f9e30417cb6f7346390426
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: introduce basic SCSI device support
> 
> This commit introduces struct scsi_mpath_device, the scsi_mod.multipath
> module parameter, and per-device multipath allocation and release hooks
> during SCSI LUN scanning and device teardown.
> 
>> diff --git a/drivers/scsi/Kconfig b/drivers/scsi/Kconfig
>> index 90b65bebec703..2491fdf6f563e 100644
>> --- a/drivers/scsi/Kconfig
>> +++ b/drivers/scsi/Kconfig
>> @@ -76,6 +76,16 @@ config SCSI_LIB_KUNIT_TEST
>>   
>>   	  If unsure say N.
>>   
>> +config SCSI_MULTIPATH
>> +	bool "SCSI multipath support (EXPERIMENTAL)"
>> +	depends on SCSI_MOD
>> +	select LIBMULTIPATH
>> +	help
>> +	  This option enables support for native SCSI multipath support for
>> +	  SCSI host.
>> +
>> +	  If unsure say N.
>> +
> 
> [Severity: Low]
> Should SCSI_MULTIPATH depend on SCSI instead of SCSI_MOD?
> 
> SCSI_MOD defaults to y when SCSI=n and BLOCK=y:
> 
> drivers/scsi/Kconfig:
>      config SCSI_MOD
>      	tristate
>      	default y if SCSI=n || SCSI=y
>      	default m if SCSI=m
>      	depends on BLOCK
> 
> When CONFIG_SCSI=n and CONFIG_BLOCK=y, CONFIG_SCSI_MULTIPATH=y can be
> enabled, which selects CONFIG_LIBMULTIPATH=y while skipping scsi_mod.o and
> drivers/scsi/scsi_multipath.o.

ok, if you think so :)

> 
> [ ... ]
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> new file mode 100644
>> index 0000000000000..97f7513b47122
>> --- /dev/null
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -0,0 +1,150 @@
> 
> [ ... ]
> 
>> +static int scsi_mpath_unique_lun_id(struct scsi_device *sdev)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev = sdev->scsi_mpath_dev;
>> +	int ret;
>> +
>> +	ret = scsi_vpd_lun_id(sdev, scsi_mpath_dev->device_id_str,
>> +				SCSI_MPATH_DEVICE_ID_LEN);
>> +	if (ret < 0)
>> +		return ret;
>> +	else if (ret == 0)
>> +		return -EINVAL;
>> +	else if (ret > SCSI_MPATH_DEVICE_ID_LEN)
>> +		return -EINVAL;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Low]
> Should the truncation check test ret >= SCSI_MPATH_DEVICE_ID_LEN instead of
> ret > SCSI_MPATH_DEVICE_ID_LEN?
> 
> In scsi_vpd_lun_id(), a T10 Vendor ID designator with 252 or more bytes is
> clamped to id_len - 4 (252) and formatted with snprintf(id, id_len,
> "t10.%*pE", ...), which truncates device_id_str at 255 characters plus the
> NUL terminator and returns 256 (SCSI_MPATH_DEVICE_ID_LEN). Testing
> ret > SCSI_MPATH_DEVICE_ID_LEN accepts that truncated identifier.
> 

ok, I can address

> [ ... ]
> 
>> +MODULE_LICENSE("GPL");
>> +MODULE_DESCRIPTION("scsi_multipath");
> 
> [Severity: Low]
> Does linking scsi_multipath.o into scsi_mod.o emit duplicate MODULE_LICENSE
> and conflicting MODULE_DESCRIPTION entries in scsi_mod's .modinfo section?
> drivers/scsi/scsi.c already defines MODULE_DESCRIPTION("SCSI core") and
> MODULE_LICENSE("GPL") for scsi_mod.

I have never seen an error, but I can check this.

> 

