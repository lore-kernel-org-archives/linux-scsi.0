Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523796;
	b=MT9Op9heZvVKVZY8X7J3RucKA6/s6bx7regM+vOb7mb4BwCJKE2KkfEOji4W3r4HFoOi
	 tY4MpKzPNNWtZEnqUeJkd25Pm3u2T/ukRdajUpxZwAH/2wBAlov6w64aHBuQpVn76WZxE
	 VvN5o8G+uL88yvAB8I+ppzCM0+muXfconwsGSdjRCZEbOQt7k1UjAM4qT6zDYvwXXeqk7
	 LBJCFzQC2suTo8GNpUdQBDEjvl3sK/tcWL1NcqI5d+smX5UHqBfqTmXxwOH5XJPqdhPZT
	 WotnQ8XqAQq3NfAw8n4MmAeDmLw7ejBHzy84RJmgIX9tqVAXc5b1fuL6vXAVbVfjXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523796;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AzV782ZJa1SvTP+CqzqEJas97MsDoUUYMOfilXOBjOA=;
	b=wTAHbQ6/U41SEN3IKS2EHB2Va8dXLBQ/NdsmMMToVIslFmD5RJEDMDX1QNCi6ZPFTUxN
	 D/PraDVwybMjq7mn9AzabOGiAb4O6HwtHix3IMsi0QGkilFL2ZtrFFnwOjooHz8a1iriS
	 uEKd7z4yIN7uUpU9OIZB2RLVRU/Mpv6j3Dlwhd5gyBd10r+l4F2MvxOfcilsCRjpkQqwP
	 CoHqbOXVdudJMDAnROQpR99BWnZxPBICSbRSayKeiL76lMM00PRgMhPu4WQ8r6wvjPT7+
	 1bO1eTgJBgzm5tk2i6IlFFi9lR2MJmElC8WbKo3YoTfUra/strix5sq1mS+ptl1Ik8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKTQZlq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F49606A31F;
	Tue, 29 Dec 2026 05:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKTQZlq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CC4E1F000DA;
	Tue, 29 Dec 2026 05:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798523795;
	bh=AzV782ZJa1SvTP+CqzqEJas97MsDoUUYMOfilXOBjOA=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=EcKTQZlqUFpD7uZHvLSOSsRT+F2kceHppCt+BmavNw9el9kWQZB7KYs6Smwaz8reb
	 Wb0pr3TI3pVgIaXfsBImDF1sSb9rYvLliof2xLOZtA66inWFYaG2AYKKD87eZLyYUQ
	 eo6AKCq9Gafn0nUZUUq6kahWgaU3Fa/YkgCOKGGq/uzvJOBtpwNTnCqhsb64IxDate
	 ZNp5BNLgdLxVrdqu64KhpWOkoh+6vuuzNNUPxqD5SfRAWbw4yQP8DzNiNTObtrvtkE
	 cXXiFr2p9orwbc9OiRXyUzz4CYMmcnNSPVJ8ejg/zCXOLb7p4G7pwIo4s4tP6sAJg9
	 iCxVrhUpAq3wg==
Message-ID: <a980f6ea-4dad-4f19-8a4e-0b3a43ab9ac0@kernel.org>
Date: Tue, 29 Dec 2026 14:56:33 +0900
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
Subject: Re: [PATCH v2 1/5] scsi: sd: fix cache_type_store() race with
 sd_read_cache_type()
To: sashiko-reviews@lists.linux.dev, linux-scsi@vger.kernel.org
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-2-dlemoal@kernel.org>
 <sashiko-outbox-291176@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <sashiko-outbox-291176@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 14:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] scsi: sd: cache_type_store() still mutates cache_override
>   outside limits_lock
> - [Low] scsi: sd: inaccurate Fixes trailer in commit message
> --
> 
> commit c772e6951b011bea2d4f84826f190b67bb33323d
> Author: Damien Le Moal <dlemoal@kernel.org>
> 
>> scsi: sd: fix cache_type_store() race with sd_read_cache_type()
>>
>> cache_type_store() and sd_read_cache_type() may both set a SCSI disk WCE
>> and RCD flags without any mutual exclusion. Since sd_read_cache_type() is
>> called with the disk queue limits locked (after a call to
>> queue_limits_start_update()), move setting WCE and RCD in
>> cache_type_store() under the same queue limits lock, after calling
>> queue_limits_start_update().
>>
>> Fixes: 1122c0c1cc71 ("block: move cache control settings out of queue->flags")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
> 
> [Severity: Low]
> Is 1122c0c1cc71 ("block: move cache control settings out of queue->flags")
> the right Fixes target?  That commit moved cache control into queue_limits,
> but the unlocked sdkp->WCE and sdkp->RCD updates in cache_type_store() were
> already present from 39c60a0948cc ("[SCSI] sd: fix array cache flushing bug
> causing performance problems").  Should this be:
> 
>   Fixes: 39c60a0948cc ("[SCSI] sd: fix array cache flushing bug causing performance problems")

The queue limits locking was introduced well after this commit in 6.11. So yes,
1122c0c1cc71 is the right fixes tag as all kernels before that have no mechanism
to prevent concurrent runtime updates of a disk queue limits.


-- 
Damien Le Moal
Western Digital Research
