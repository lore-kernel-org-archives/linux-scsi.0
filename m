Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524306;
	b=qQFXxGaHk+qWRCb0FOnn4TV7D+22D/pycJkBEmA1r8ehEXkVNnjDOUmoGEMgB9RHyyPY
	 0SpEUrqmrSQzWUSvRpmq7ST7m80NigxfbdMf6ddV5KlqTwi6PmEJOQgH09P43N3NpBaTd
	 gnaKCSRWTO7BbD5L87q23QlOpAB+ruTtxAcWyaaHV7+OlYkKuAc3yLDmUjH//pi0RcH5Y
	 9ekgC0cD27h3efZpg7RuM0gdr4sgIbmhC+006YteyrUWbSzusiAc5MT5YsIEco9M5w3lu
	 Z1xR1SdAwvk45330sAU4Kvo9DmwMcAoeVUCIZeQmmE08rkb5C01k5EHzk76EiGv+Kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524306;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CTvSmoLuH4UYP2GX7725kA5/CYmxzEuuiB0/qctTVdc=;
	b=pUl9PWZkLs5D5YEIrCu+l7mIwsjl1btJ1s2IZFx9Oy583jTMpoxzzT4W/oWoLmNk4EPR
	 XAuIDFqp7bdiegzciu5KJtRlO29jsbWUOpY29Y+0Ss5pRj+vVwsK8i6LvHm8IdQsprrBi
	 E5G2QR7diEm7MKVU7mkl8VHBTbsYo8olRoOAe7/gm+CsjHCqMuznAxSLOCwzpOiTKpKX2
	 VUxuVaCEgVows20dOeIkBr34s1dvSx2G/9UB3Hy/EqP9SyFtlNVeOiIuSdldlGFxZFqcj
	 xoIpm4tzQvkVoEEbQNGakGcfR14KsDUILaZp1SH0npnoUtqZU3Zc1DW/+T3BxshKBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NSoDhKOX;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE32B606A330;
	Tue, 29 Dec 2026 06:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE32B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NSoDhKOX
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 4936220B7166; Mon, 28 Dec 2026 22:05:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4936220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798524301;
	bh=CTvSmoLuH4UYP2GX7725kA5/CYmxzEuuiB0/qctTVdc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NSoDhKOXYu4MIwP2q+3IEPmiB/m5kjqkw2zwMWPseloCaeCn8n5ygzRHtZwYs9GTE
	 oTQLRV2kLppAXzPn+WBmgltui6WEBIxeN90MFo5BnG8fI0IdHS9Nuw7uWkfJWAnhOk
	 uJnCnTIGfJ53+GPR8vWtcZbv3x4IJw3FBtHdVFwE=
Date: Mon, 28 Dec 2026 22:05:01 -0800
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Shradha Gupta <shradhagupta@microsoft.com>,
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: Re: [PATCH v2 2/2] Drivers: hv: vmbus: Reject oversized packets and
 cap storvsc transfers
Message-ID: <azNNjaxoOSLLkcIz@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
 <20261228050340.1018278-1-shradhagupta@linux.microsoft.com>
 <328a47a2-c966-46ed-a7af-940ae24ff735@linux.microsoft.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <328a47a2-c966-46ed-a7af-940ae24ff735@linux.microsoft.com>

On Mon, Dec 28, 2026 at 02:41:30PM +0530, Naman Jain wrote:
> 
> 
> On 12/28/2026 10:33 AM, Shradha Gupta wrote:
> > The VMBus descriptor encodes packet length in a 16-bit field in units
> > of eight bytes. Check the header and data length sum before rounding
> > and encoding it, so neither arithmetic overflow nor truncation can
> > produce a descriptor with the wrong length.
> > 
> > Each storvsc data request carries one PFN per Hyper-V page. Cap the
> > transfer size reported to SCSI so the packet length fits in the
> > 16-bit field, allowing an extra PFN for an unaligned buffer. The usual
> > 4 MiB block-layer limit is well below this bound, but max_sectors_kb
> > can be raised up to the hardware limit. Checking the default at build
> > time would not bound that runtime limit.
> > 
> > This is preventive hardening; no oversized request has been observed
> > under normal queue settings.
> > 
> > At probe, reject a host maximum below PAGE_SIZE before requesting
> > subchannels. The block layer requires a queue to support at least one
> > guest page. Rounding a limit smaller than one Hyper-V page down to
> > zero would cause SCSI to treat it as unspecified. Keep rounding in
> > Hyper-V page units.
> > 
> > Apply this check only at probe, where storvsc sets the queue limits.
> > Resume queries the host again but retains the existing queue limits.
> > Leave reconnect behavior unchanged.
> > 
> > If VMBus rejects the packet length with -EINVAL before sending, no
> > completion will arrive from the host. Unmap the command, free any
> > allocated descriptor and complete the command locally with an error
> > and a full residual. Keep the existing requeue behavior for -EAGAIN.
> > 
> > Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> > Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
> > Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> > ---
> >   drivers/hv/channel.c       | 28 +++++++++++++++++---
> >   drivers/scsi/storvsc_drv.c | 52 ++++++++++++++++++++++++++++----------
> >   include/linux/hyperv.h     |  6 +++++
> >   3 files changed, 68 insertions(+), 18 deletions(-)
> > 
> 
> 
> LGTM. However, please see if there is a scope of breaking this into 2
> patches, since we seem to be solving multiple problems here.
>

Thank you Naman!
Initially I did consider seperating the two changes but that added some
additional complexities, to handle cases if the two patches were not
applied together. Considering that, it seems simpler and safer to just
combine those.
 
> Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
> 
> Also, it would be good to wait for a couple more days for Michael's
> review before picking this in Hyper-V tree, since he may have follow-up
> comments since his review on v1.
> 
> Regards,
> Naman
