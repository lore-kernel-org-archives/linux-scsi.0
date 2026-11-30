Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001086;
	b=N8WtpBQOOsFijD1AMlpUwraGJCXblcFxRwoF25B4qOXwnEJ9pD9ZAYb4J4riLMQoVAXk
	 oe0Iwc3NKlR6377gyQmNdEWYKMf4sZf7OWCZ+FPtbYzXr6TYaSNzDPTgGvyPt7+eKv1iy
	 Hysx5ZlHVsGFTVMU1seD/gMEP3gCYJBZyt/DLcnTjcH6iz9M7c7JO/cjaEnABagZvB+xA
	 L1hglGqKTPpOm7IuRGFIipEZAx1BwsWm9WWTm8Wq+tVtiqc1h9Vx31vqhPqxcvBWpg3wr
	 2fbaOJ0KMlEq2t/pC4lqodH8JftXZKd7T6GkVL3nq/KrP5QBTjFO6pDIfu2mI0JYFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001086;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5FXtJ7jQGQD/QHBeF5GOMk0yAfHR9fsyQefDXq48ACI=;
	b=W+pLtsTxoy/1dQz8zgaMPoDY2aHfC/RZNSzC5JS7HHdtKyUSUs7jil2cwyn2kKJvSvV2
	 obt4nIEwG/tdk9TFRj3AvmyBVqp5xZIAnaJjmu+l0YBtRDXauiFfgs8t3ONfxRQ/4nCt4
	 cp91FTnNk12C8aihwDeVruw8KOb9K8vyNcekXmRSwxd+AyfpnBiaZumiaogCd5apEmtQz
	 p2cZy4vn4XiA8ST65NRWRUNf5CpPgvf9uTFF4E0w5aEPaEEH8EzHo69YEWUbMxkrUQCbP
	 HDxiprsGHD9dX2sc7hsXfujUhklE/nDiGhq2mwzLpQJiVd/1hpWsripKJhtIEtZjjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=Ssj4l2GO;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=PUnyff2N;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2274F606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 01:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2274F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=Ssj4l2GO;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=PUnyff2N
DKIM-Signature: a=rsa-sha256; b=Ssj4l2GO+/Es5sxiG+R6D5rWUlNNliKzsuC/Q8M2aPdLu2d1vaPN9nFgKCzE5BSdhJmRbE5nbHH4tyVbksgex2dv/RLTKJ+ompUhvRZpMoDts8jA1fVojOOX7PhMIgujVwwaYyVkQbabZ3XGlrwZEoIZNpWWdQDkWvwtX1NwhgLb2OVgx1KEi28Iym+X43aU/v203jQ7F0msxuxf/MnRKTr/Mv4Pl7QBvnGydpASMqxosql5ivAwhLr16sPOTkPeIirbwhZ+gFjUTm6Nt58dpRE+3nzJk4EVNWLrXeBKi61MUtzoo18jz2KnTeTDQb4a8NIm8aWnDOC5hxtLQAyPVg==; s=purelymail3; d=atomlin.com; v=1; bh=ARJgmlzTZPJjmffxK5VS1DjTWAphn+zm/Pbvikk3Zt4=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=PUnyff2NcOFKVPudNlDxlx3VQ6Bs9+08vfpQTqKwKd0TWmTjVRF6U5fv7sBE1baXs6qarfsh+YE4JtKKpOaJjG50MdxqCWZYEGMmPsgJh1Nqo/mTzmznI+voYEEkneChFWAIDQrmwIw/+qFqB9TQXKc7FDPP5cxE9g/NdOC6HRf6nY2+99JFDAi/mqaT0lecEBQntcHm7Hm2rNlafpHD8+tQpsmAxffYYJX8629iEbQYvKzU5nwdgsTs7w3nNPzC4QcZdrLESx8G5wdvpPaa3Hpxd2OsFNxZe+Bb9G66lFFT29VlRI9BSd9BpCE/NhtDhKYCkNmzpUCnetrSAvgF1A==; s=purelymail3; d=purelymail.com; v=1; bh=ARJgmlzTZPJjmffxK5VS1DjTWAphn+zm/Pbvikk3Zt4=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2060818983;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 01:11:19 +0000 (UTC)
Date: Sun, 29 Nov 2026 20:11:19 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v17 06/10] blk-mq: prevent offlining hk CPUs with
 associated online isolated CPUs
Message-ID: <muh6xtjxo7vx2kjkdnyzzln4xfhoqcy6pcfh3yucq27quwzkam@5idzubkwcxar>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129072612.257915-1-atomlin@atomlin.com>
 <sashiko-outbox-239399@kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239399@kernel.org>

On Sun, Nov 29, 2026 at 07:46:16AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] blk-mq: missing kexec shutdown exemption in
>   blk_mq_hctx_can_offline_hk_cpu()
> - [Medium] blk-mq: blk_mq_hctx_notify_online() activates hctx without
>   online hk CPU
> --
> 
> commit b727ebd4323e3c57fb0bd576c67e6c3d028b7b3e
> Author: Daniel Wagner <wagi@kernel.org>
> 
> blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
> 
> This commit adds blk_mq_hctx_can_offline_hk_cpu() to prevent offlining
> the last online housekeeping CPU mapped to an hctx while any isolated CPU
> mapped to that hctx remains online.
> 
> > diff --git a/block/blk-mq.c b/block/blk-mq.c
> > index d9ab295be4d92..94a5ef154e5ab 100644
> > --- a/block/blk-mq.c
> > +++ b/block/blk-mq.c
> > @@ -3718,6 +3718,76 @@ static bool blk_mq_hctx_has_requests(struct blk_mq_hw_ctx *hctx)
> >  	return data.has_rq;
> >  }
> >  
> > +/**
> > + * blk_mq_hctx_can_offline_hk_cpu - Check if a housekeeping CPU may go offline
> > + * @hctx:	Hardware queue context being evaluated
> > + * @this_cpu:	CPU going offline
> > + *
> > + * Prevent offlining the last online housekeeping CPU mapped to @hctx while
> > + * any isolated CPU mapped to @hctx remains online, avoiding stranded I/O
> > + * submissions. System suspend and hibernation are exempted via
> > + * cpuhp_tasks_frozen.
> > + *
> > + * Return: true if @this_cpu may go offline, false otherwise.
> > + */
> > +static bool blk_mq_hctx_can_offline_hk_cpu(struct blk_mq_hw_ctx *hctx,
> > +					   unsigned int this_cpu)
> > +{
> > +	const struct cpumask *hk_mask = housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
> > +	int cpu, fallback_isolated_cpu = -1;
> > +
> > +	/*
> > +	 * During system suspend or hibernation, tasks are frozen and all
> > +	 * CPUs are being taken offline. Allow offlining to proceed so
> > +	 * suspend is not aborted.
> > +	 */
> > +	if (cpuhp_tasks_frozen)
> > +		return true;
> 
> [Severity: High]
> Can this trigger BUG_ON(num_online_cpus() > 1) in
> smp_shutdown_nonboot_cpus() during a kexec reboot?


Good find.

Unlike suspend and hibernation, smp_shutdown_nonboot_cpus() during kexec or
system shutdown offlines non-boot CPUs in ascending CPU ID order with
cpuhp_tasks_frozen == false after system_state has transitioned past
SYSTEM_RUNNING.
I will extend the check in blk_mq_hctx_can_offline_hk_cpu() to:
  
        if (cpuhp_tasks_frozen || system_state > SYSTEM_RUNNING)
            return true;

> [Severity: Medium]
> Can an hctx still end up active with an online isolated CPU and no online
> housekeeping CPU if the isolated CPU is offlined first, the housekeeping
> CPU is offlined next, and the isolated CPU is then brought back online?
> 
> Once all isolated CPUs mapped to an hctx are offline,
> blk_mq_hctx_can_offline_hk_cpu() allows the last housekeeping CPU to go
> offline, setting BLK_MQ_S_INACTIVE and shutting down the hctx's managed
> IRQ.  When an isolated CPU mapped to that hctx is brought back online
> before any housekeeping CPU, blk_mq_hctx_notify_online() clears
> BLK_MQ_S_INACTIVE without checking whether a housekeeping CPU is online:
> 
> block/blk-mq.c:blk_mq_hctx_notify_online() {
>     ...
> 	if (blk_mq_cpu_mapped_to_hctx(cpu, hctx))
> 		clear_bit(BLK_MQ_S_INACTIVE, &hctx->state);
> 	return 0;
> }
> 
> Because the isolated CPU is excluded from the managed IRQ affinity mask
> and hctx->cpumask, the hctx becomes active for I/O from the isolated CPU
> with its managed IRQ still shut down and no online housekeeping CPU to
> run its block kworkers, causing I/O stalls.

I see. When isolcpus=managed_irq is enabled, an inactive hctx whose
housekeeping CPUs are all offline still has its managed IRQ in
IRQD_MANAGED_SHUTDOWN until a housekeeping CPU mapped to that hctx comes
online.

I will update blk_mq_hctx_notify_online() to only clear BLK_MQ_S_INACTIVE
when the CPU coming online is a housekeeping CPU in the next iteration.


-- 
Aaron Tomlin
