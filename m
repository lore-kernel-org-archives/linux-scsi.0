Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449096;
	b=rV+DBP1ZVdtyRKanVYrCUv14IKqe6n1UDz8bhF2VVjcyglJVwxn89LdgzBRz9BI/YYI4
	 lm624fWhrpjGhDfalkjLegqaYM9EOWQGeeaZVBh3lBy3Z+MAkWi43KOl1Zf7JPFU2VRF6
	 VvZkSultAKbSTiOJ5x7Gbcpx5ikoKX+nozK4yiuGvNNsNFPsZKtHLMOm7czoSIoWDS3eh
	 FZRmPDwtU6ks1+d5ybD/TpoMRyXmsJzgCd92XVOW0Vkh3BlReJQi9FFmsyr7tplEo6S8d
	 3JbxuRDLxrmWFuQ1SR9QcGWMwn+5IQbm6GK+2iAoXceqyMQR2i49Ef4LjHLDNgSho5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449096;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=oGFjUKZjkwoaDr6N1X1KY4DyYsWzfJs9JHRCkFeUvhM=;
	b=n3V8KSxo9hOfDW8jqoDDISOd3+vMJsjUGKcc2L3tOZjkzjGikEyxZRI1Mfn58HGe+ulL
	 xrVyazO4cLpt7rE7btRnVp7GegyoCy3rS1SVUlntcPGE2dBQCnx/32ZecExztzxoB6NG7
	 8I+KIrb9vkshvuB9BkR2N879seIpMUJbBc1RwJYx8STZoF4km9nmdi9m04Q06AuMIn3JA
	 5Z7s0AFvd2jsRKH9Wba4EwT86NP2djXVgwc8UtXhFSATgWUz7UE4ACYNL5BOsAPNdwVMO
	 diSQZjKB8NrhAR9i4zoqYQC/Y1cnIqdu5+yJ/NI644LY3bimIWI0HY0mf/kNsV7Bs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ov4n9BeI;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3316606A31F;
	Mon, 28 Dec 2026 09:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3316606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ov4n9BeI
Received: from [10.7.70.20] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id DB5B220B7166;
	Mon, 28 Dec 2026 01:11:27 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DB5B220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798449091;
	bh=oGFjUKZjkwoaDr6N1X1KY4DyYsWzfJs9JHRCkFeUvhM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ov4n9BeIaNuoLdjnbKgUwMt5CC+w+fUj/XaSfOmKuvGMuG78RsEz0u+ihSFnFC86+
	 bNTozKqVy4iv0vgvUHp0VMQUg0Hu32/gbvhp/9hlhgABEiuDEXk3itPXF2Qy6cQyR5
	 VEOZM+HuvANUAbpOLn7QwLYfN5LjRv77sy3nqVGg=
Message-ID: <328a47a2-c966-46ed-a7af-940ae24ff735@linux.microsoft.com>
Date: Mon, 28 Dec 2026 14:41:30 +0530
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
Subject: Re: [PATCH v2 2/2] Drivers: hv: vmbus: Reject oversized packets and
 cap storvsc transfers
To: Shradha Gupta <shradhagupta@linux.microsoft.com>,
 Allen Pais <apais@linux.microsoft.com>, Hamza Mahfooz <hamza@kernel.org>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Shradha Gupta <shradhagupta@microsoft.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Erni Sri Satya Vennela <ernis@linux.microsoft.com>
References: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
 <20261228050340.1018278-1-shradhagupta@linux.microsoft.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261228050340.1018278-1-shradhagupta@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/2026 10:33 AM, Shradha Gupta wrote:
> The VMBus descriptor encodes packet length in a 16-bit field in units
> of eight bytes. Check the header and data length sum before rounding
> and encoding it, so neither arithmetic overflow nor truncation can
> produce a descriptor with the wrong length.
> 
> Each storvsc data request carries one PFN per Hyper-V page. Cap the
> transfer size reported to SCSI so the packet length fits in the
> 16-bit field, allowing an extra PFN for an unaligned buffer. The usual
> 4 MiB block-layer limit is well below this bound, but max_sectors_kb
> can be raised up to the hardware limit. Checking the default at build
> time would not bound that runtime limit.
> 
> This is preventive hardening; no oversized request has been observed
> under normal queue settings.
> 
> At probe, reject a host maximum below PAGE_SIZE before requesting
> subchannels. The block layer requires a queue to support at least one
> guest page. Rounding a limit smaller than one Hyper-V page down to
> zero would cause SCSI to treat it as unspecified. Keep rounding in
> Hyper-V page units.
> 
> Apply this check only at probe, where storvsc sets the queue limits.
> Resume queries the host again but retains the existing queue limits.
> Leave reconnect behavior unchanged.
> 
> If VMBus rejects the packet length with -EINVAL before sending, no
> completion will arrive from the host. Unmap the command, free any
> allocated descriptor and complete the command locally with an error
> and a full residual. Keep the existing requeue behavior for -EAGAIN.
> 
> Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> ---
>   drivers/hv/channel.c       | 28 +++++++++++++++++---
>   drivers/scsi/storvsc_drv.c | 52 ++++++++++++++++++++++++++++----------
>   include/linux/hyperv.h     |  6 +++++
>   3 files changed, 68 insertions(+), 18 deletions(-)
> 


LGTM. However, please see if there is a scope of breaking this into 2
patches, since we seem to be solving multiple problems here.

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

Also, it would be good to wait for a couple more days for Michael's
review before picking this in Hyper-V tree, since he may have follow-up
comments since his review on v1.

Regards,
Naman
