Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919932;
	b=c6FSbPvMo2Q60P2cmx9ZwZq8sYRXoqCAe7nNAw/9kZSypPNDPNUbeUHC1yxasOcJxpGs
	 X5FNhsthCjmmXE1d/xgL5QROj0viqnObAutjOdVXBFmOPRmyd/d9/fG+0T2QoVgEGHxOz
	 CQtGjh0mc1k+Yqdv5Kdkj/jvs9ZFwDdHwpsidKkuNDoNC+5npNkbGzgYT3P/YR+OdkTdB
	 Uo/lGFIp8Jg4SSI8bdK8ZlT6XjfedLEkwPhid+sPtxgyVNj7ipnvyTVH0TXrSYzjkYcVh
	 kmvqLUeLcQkknOLPSzWU+40FUbCREMPIiUZR0qmIbE3XHI6zKaFwZMRIk30HSMLG3Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PVSybHTHdejtrxflvh0Us8fXt5CBNG1TV/aocBYXdUk=;
	b=WJGOc9NP0DTCs1t1mhwt+PRcs6NIsLO0KCvvEhWWUqZZguf29acCcpzJA8FRzawqlLWV
	 Py4Jb0t49C5KLoj4u3ScSiTMc/IqpJZKeJHuc2tUb4Nw8AENu86HVtWb8xTQZuFUtKYEZ
	 T9z0ZK5zOQuCMRKSnA1inLUD5Dlv31+C4tZ31kwcsK3f8POV5KV8PeaFyhPWmm00h2RJl
	 fnZv7+F0tFuFv+5SU/pL/JRCt0T28wJjIF82tWWKcQXPM6zM2/5PqTsEg2ws+4kYF0svu
	 eN5zPf/izZc6UDwcapL/sylusW1PWSs5J/nb29GHw85fI92TWUroOHVso8Vj/H/Lpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LdvtBE5v;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6450606A323;
	Sun, 29 Nov 2026 02:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6450606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LdvtBE5v
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jcWYl2Dpnzlfvq7;
	Sun, 29 Nov 2026 02:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1795919928; x=1798511929; bh=PVSybHTHdejtrxflvh0Us8fX
	t5CBNG1TV/aocBYXdUk=; b=LdvtBE5vm1R1KSjy3VxLfn40efMDZLfAfl4a/qAz
	Hx/MhCIjqFIL5wtv/35oFWhFAi1jnP1eR4c7qKzX5E2rD1o24cn5YQgDosctwgr2
	8+z9OMJJ9io2DRVaxxTshwVTz6fK+7a2cXfBFWlm56Znwv6aXJDR4k3i3Viwjp8Y
	pKUzl9v1iHodGb47S100BPVF9QE6UKdHJBbEXo9JYxIKrq0HAM44GSiCcTK4GGyv
	eCGQ+qE+74ty5CKYCaNBKNozR2qnm6r6FDagb/yKEnx1zKjW5I7l5bCKZYAIXgqa
	6kLD3LOzNpW9ZIyvouDgfgendZtSVRKCkoxNBF/kmax9pg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 02pBF5ICw0Gk; Sun, 29 Nov 2026 02:38:48 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jcWYh133nzlfvps;
	Sun, 29 Nov 2026 02:38:48 +0000 (UTC)
Message-ID: <79cccf57-7539-41c5-a4d0-dd71336f1111@acm.org>
Date: Sat, 28 Nov 2026 18:38:47 -0800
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
Subject: Re: [PATCH v2 2/5] scsi: sd: Fix data corruption in WRITE SAME(10)
 write zeroes
To: Chris Down <chris@chrisdown.name>, "Martin K. Petersen" <mkp@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <cover.1795842371.git.chris@chrisdown.name>
 <d7cba111662e11f810404d5f39cc72b4a357f442.1795842371.git.chris@chrisdown.name>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <d7cba111662e11f810404d5f39cc72b4a357f442.1795842371.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 1:26 AM, Chris Down wrote:
 > +/* WRITE SAME(10) only has a 32-bit LBA field. */
 > +static bool sd_can_use_ws10(struct scsi_disk *sdkp)
 > +{
 > +	return sdkp->capacity <= 1 + (sector_t)0xffffffff;
 > +}

(sector_t)U32_MAX + 1 is easier to read than `1 + (sector_t)0xffffffff`.

 > @@ -630,6 +636,11 @@ zeroing_mode_store(struct device *dev, struct 
device_attribute *attr,
 >  	if (mode < 0)
 >  		return -EINVAL;
 >
 > +	if (mode == SD_ZERO_WS10_UNMAP &&
 > +	    (!sd_can_use_ws10(sdkp) ||
 > +	     sdkp->max_ws_blocks > SD_MAX_WS10_BLOCKS))
 > +		return -EINVAL;
 > +
 >  	sdkp->zeroing_mode = mode;

Unlike provisioning_mode_store() in patches 3 and 4, zeroing_mode_store()
neither acquires q->limits_lock nor freezes the queue (nor updates
max_hw_wzeroes_unmap_sectors). That leaves several races:

1. Race with sd_revalidate_disk(): zeroing_mode_store("writesame_10_unmap")
    can pass the check while capacity <= 2^32 and max_ws_blocks <= 0xffff,
    get preempted, and write sdkp->zeroing_mode = SD_ZERO_WS10_UNMAP after
    sd_revalidate_disk() grows the disk past 2^32 blocks (or raises
    max_ws_blocks > 0xffff) and switches away from SD_ZERO_WS10_UNMAP.

2. Race with max_write_same_blocks_store():
    - Growing max_ws_blocks past 0xffff has the same TOCTOU, leaving
      SD_ZERO_WS10_UNMAP active with max_write_zeroes_sectors > 0xffff
      blocks.
    - Shrinking max_ws_blocks while large write zeroes are queued:
      max_write_same_blocks_store() writes sdkp->max_ws_blocks before
      taking q->limits_lock or freezing the queue, then waits in
      queue_limits_commit_update_frozen() for queued requests to drain.
      A concurrent zeroing_mode_store("writesame_10_unmap") sees the new
      smaller sdkp->max_ws_blocks and switches sdkp->zeroing_mode while
      larger requests are still draining, causing count truncation.

If zeroing_mode_store() uses queue_limits_start_update() +
blk_mq_freeze_queue() + queue_limits_commit_update() + unfreeze (like
provisioning_mode_store()) and updates lim.max_hw_wzeroes_unmap_sectors,
it closes these races and fixes the stale unmap limit after sysfs
writes.

Thanks,

Bart.
