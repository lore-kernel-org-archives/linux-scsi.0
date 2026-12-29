Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524853;
	b=hej6nWFCUaIzKxfPQB9qRHyJJx2JCaMdyb5kH0mGiBVSLG7wUhcFhkgoxYpH3USqrUxq
	 yqxgsmHwTRcJL91GOqUHQbRh6VuEQhUDGG6LXcqW5gzWAHwVrSLreJbwFpnLawkpPEL14
	 5M+gKLNIiiXL19Z1xFCPY5uuuIBPLZ1nPDsKw2Wgtgeq6tLXD2vS7HG0rbe52HjAOEnlj
	 0Kytrnw4HSFHyvn6mVQ00PcsNovKE5wXJuuIZj5thlC5QYlDMo2v8xFL3WOtw5bR28b+9
	 eHWdxwcqhUDLjZJaj1gVxHJzekVKIPh1e9/uSNQROgB3ibM59Kw798CnHCQrE3pbPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524853;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Qmn4Vax0qiR4bCU8ui1SWy7rzSJ5sT11VnO8G93vis=;
	b=u1BUQjPaAw8LE7O7OzR1JTlD5DgeP7F7RaMtcvkrCNS3mTsjhBDjhclO20fb4ILB/imj
	 NHeHcB2/6kDto/xomR553mMzDpityCHkxfNHDluChflE3OfZr9WzKabhAGkSpf6J7eMYw
	 xLHSq01lWAfESim5nT04KEMElfM2CkrhtJVtJT7zgnLc8JlnK2G1j3c2rw9Tn/gqjhfsX
	 /A/P1ppG93GKAzRz7GD0T15KkGS2PBUZHANItKQG5Dbhnics0rzadsSqP/MWQU51QGXEz
	 59J1LkjPXvp2tEnWPrB5RU4mfULDg60JyHl2EwLivOfPsL/jOIFtPmabm+MfKfnE5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/ik/W3H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7B2606A31F;
	Tue, 29 Dec 2026 06:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/ik/W3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AD71F000DA;
	Tue, 29 Dec 2026 06:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524853;
	bh=9Qmn4Vax0qiR4bCU8ui1SWy7rzSJ5sT11VnO8G93vis=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=c/ik/W3HWqAeZydcp6B0Dwok3J+NNz2pAp0OPuZ3z3FbII7J2XrVsgfCcZuv9+oqM
	 kXWwbbfV44WURkkapuf4TRbMad+YzUfodnUPQfPO3jLpyKRLxg8LVCvIQ1KfJux9zo
	 utgwkzWOy1JmnmwEEjTs7IwKa59uXH3JMxJue498sMzKhRRUtXbj/3+1zXnOK9xvlG
	 Uu5Bdw4RaHXNOrNyDbumqwZ9s8xHdJlKdLHl5MraCahAKwTFGaZgKNQvOiGIzrwsqZ
	 57wwYMNSLGWrghtZM0A5y4VM62/9qYY1iiyR/6Ljcybpo71Mc51TTYLirN2zaM2+ha
	 VFmEF0xiVItFw==
Message-ID: <1d1943ff-0117-45b0-b45e-6064c90e016e@kernel.org>
Date: Tue, 29 Dec 2026 15:14:09 +0900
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
Subject: Re: [PATCH v2 5/5] scsi: sd_zbc: ignore depop feature if modify zones
 is not supported
To: sashiko-reviews@lists.linux.dev, linux-scsi@vger.kernel.org
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-6-dlemoal@kernel.org>
 <sashiko-outbox-291175@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <sashiko-outbox-291175@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 14:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: sd_zbc: runtime depop disable leaves
>   disk->nr_storage_elements stale
> --
> 
> commit 523889cf40f54f043e2ba4d10282eb55dfa6a835
> Author: Damien Le Moal <dlemoal@kernel.org>
> 
> scsi: sd_zbc: ignore depop feature if modify zones is not supported
> 
> This commit updates sd_zbc_check_depop_supported() to require support for
> SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES in addition to
> SAI_GET_PHYSICAL_ELEMENT_STATUS, clearing all depop flags if either is
> unsupported.
> 
>> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
>> index a06b8708aceb4..2576dca1a04ee 100644
>> --- a/drivers/scsi/sd_zbc.c
>> +++ b/drivers/scsi/sd_zbc.c
>> @@ -531,25 +531,46 @@ static int sd_zbc_check_capacity(struct scsi_disk *sdkp, unsigned char *buf,
> 
> [ ... ]
> 
>> +not_supported:
>> +	if ((sdkp->first_scan || sdkp->zone_info.depop_report_supported) &&
>> +	    sdkp->early_zone_info.depop_report_supported &&
>> +	    !sdkp->early_zone_info.depop_modify_zones_supported) {
>> +		sd_printk(KERN_NOTICE, sdkp,
>> +			  "Remove and modify zones not supported\n");
>> +		sd_printk(KERN_NOTICE, sdkp,
>> +			  "Ignoring storage element management feature\n");
>> +	}
>> +
>> +	sdkp->early_zone_info.depop_report_supported = false;
>> +	sdkp->early_zone_info.depop_modify_zones_supported = false;
>> +	sdkp->early_zone_info.depop_restore_supported = false;
>>  }
> 
> [Severity: Medium]
> Does clearing the depop flags here on a rescan leave
> disk->nr_storage_elements stale?
> 
> sd_zbc_need_revalidate_zones() triggers blk_revalidate_disk_zones() when
> the depop flags change, but disk_init_storage_element_mgmt() is only
> called once during __add_disk().  Neither blk_revalidate_disk_zones() nor
> disk_revalidate_zones() updates disk->nr_storage_elements.

I already mentioned that a block layer patches was submitted to linux-block to
call disk_init_storage_element_mgmt() (renamed to
disk_check_storage_element_mgmt()) from disk_revalidate_zones(). So this is a
non-issue.


-- 
Damien Le Moal
Western Digital Research
