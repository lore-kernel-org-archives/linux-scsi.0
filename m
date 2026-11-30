Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002927;
	b=hyl6XPGlOGGay7IS3gSaX8M7ifB+U5PT5B2qpTCapE8d9QxQaqpoDJDzFwuuYnmjefWJ
	 eOTSUaVjPpymvkywRcGpzX35bDFeffZILVv+wPgiTkV2nELwaDe6cFh5jgqF/AvSL4JIC
	 K2N8SU+VOJiVYyrn/MnicHNSfxbOHAu6+HQvmxZpJNuLdMZNtbGn2nBZwUXKHQbzl9rni
	 HdXgzsNu62va61xevNh6c8wYHdftD6GIrencwL4+0wElEq+ZxFGXOMj6+pQSVTkMe5ITi
	 9r0m8T6PVwc/kjeNYAPtHnCViL+PXmlgoMHct9G/oyclUdej2Eo4jcdbgKJ3ftLaJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002927;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nARahVlzEGElRM6JwtCCAguzYU7sI0Teg8SmAQIqsKg=;
	b=1nUeITzBtklkueerEJ/XCvdu5Mq5IyT4ii7r/CjYunHwVFR0yOoCsFQpmhr8WRXX/9EE
	 aJN6JaTl3aWWrCXep1L+WpKATzanD/r9P/WD3Iz7r7wdA1UmwQAuacIH2w8+efSIulf2V
	 77NC98Dokr5sl8MgU9NWE6o1iXh4s7pyRe/D6SpxfrmEjHZC3t7CSnn+QyE2QhTHLcDmX
	 Ueo6OAI9b+koJ59AoKsbN1hjTevJFToLnC1pBmJH7TmRN91x+OZ0yvNBNlADb3us2JPsW
	 WojWe//Y6sVWJVfVmTm9Gr9rz76rgO3EtwB0IaoM0gbIgt3D5VX/k4H8BxUeKwlM58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=U4E422HK;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=3nrY2kDe;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD4E606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 01:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD4E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=U4E422HK;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=3nrY2kDe
DKIM-Signature: a=rsa-sha256; b=U4E422HK7oMDrGj65jK1Qfoo6+PR9wcldnY+4a0c/L508wlkOquz1KYjPyg/31dcnr+l8HpMKvoA/kpSBlWwWgW74OGeu/kI8iOQZkiWweE3OYOF/6QM3QMcR08gyYWjNyrPlv34Wzv8kcT/2ED89UPNoBd14dWaxxy0VkYdm/dpnBjUSQHJbLYzfG6QAKDk7a/5zGVch93uwhDjM60yrkzGE0Tn0L5orUnWQfWld56NIPDjvCNpyhiz0mZYizAv9jpqPKWhvf9QUOgYuBf7u//M0T3RjLiSisncMi8qjvtXNzjIbI4Ye6GLD9yy+MK886H93Yu8p6loA9Qu0Lu0TA==; s=purelymail3; d=atomlin.com; v=1; bh=uekL9HZVKua0vRWu7MufHX+FfyPMO8M7iE+3/0RnhFo=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=3nrY2kDelsJIfZDujuPtfXU+9iupgOpcuRkYYE7NjLsOyuvTPkomeNUlZ4ZmCNqCWnZr/8ZgTF39S8C/IADbpaSrUothdX3KGq//DkfF3mdtQL4Ig38qCiTjeNQku+o5Upz0vPesL3LrlMwU39+slrD+FgZ+B7Yik6GNG0Xg2qz9bouiJLkzn7AsI2D4lsADr9Dg20kcyL2Bq03dUU22RxlOmLYX22rDub8YDuWl0FqgO+tnQl7J6uSupodvPzcEcJ/WfWKXy/crPw3Kl8Nx82PTjZ1eur+R0ABh7nc/WbWh/wTHezsHktLIbLlbpTmdd/bfpJvff7uU43wWcGQZTA==; s=purelymail3; d=purelymail.com; v=1; bh=uekL9HZVKua0vRWu7MufHX+FfyPMO8M7iE+3/0RnhFo=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 690330138;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 01:42:01 +0000 (UTC)
Date: Sun, 29 Nov 2026 20:42:00 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v17 08/10] genirq/affinity: Restrict managed IRQ affinity
 to housekeeping CPUs
Message-ID: <2ezhujkikpt2osdylkfkot3biaz6lt6topvwh76nbcaadkik4p@xhvgztqca2it>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129072612.257915-3-atomlin@atomlin.com>
 <sashiko-outbox-239401@kernel.org>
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
In-Reply-To: <sashiko-outbox-239401@kernel.org>

On Sun, Nov 29, 2026 at 07:48:07AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] genirq/affinity: padding excess vectors with full mask
>   collapses queues
> --
> 
> commit 7b34278d7bc0891686d6faff17c09feec98bd7c5
> Author: Aaron Tomlin <atomlin@atomlin.com>
> 
> genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
> 
> This commit restricts managed interrupt affinity masks and vector count
> calculations to HK_TYPE_MANAGED_IRQ housekeeping CPUs, while clamping the
> calculated vector count to at least minvec and padding excess vector slots
> with the housekeeping mask.
> 
> > diff --git a/kernel/irq/affinity.c b/kernel/irq/affinity.c
> > index 78f2418a89252..a4bbcaafbe366 100644
> > --- a/kernel/irq/affinity.c
> > +++ b/kernel/irq/affinity.c
> [ ... ]
> > @@ -70,19 +73,29 @@ irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> >  	 */
> >  	for (i = 0, usedvecs = 0; i < affd->nr_sets; i++) {
> >  		unsigned int nr_masks, this_vecs = affd->set_size[i];
> > -		struct cpumask *result = group_cpus_evenly(this_vecs, &nr_masks);
> > +		struct cpumask *result;
> > +		const struct cpumask *mask;
> >  
> > +		if (hk_enabled)
> > +			mask = hk_mask;
> > +		else
> > +			mask = cpu_possible_mask;
> > +
> > +		result = group_mask_cpus_evenly(this_vecs, mask,
> > +						&nr_masks);
> >  		if (!result) {
> >  			kfree(masks);
> >  			return NULL;
> >  		}
> > -
> > -		for (int j = 0; j < nr_masks; j++)
> > +		for (j = 0; j < nr_masks; j++)
> >  			cpumask_copy(&masks[curvec + j].mask, &result[j]);
> > +		for (j = nr_masks; j < this_vecs; j++)
> > +			cpumask_copy(&masks[curvec + j].mask, mask);
> > +
> >  		kfree(result);
> >  
> > -		curvec += nr_masks;
> > -		usedvecs += nr_masks;
> > +		curvec += this_vecs;
> > +		usedvecs += this_vecs;
> >  	}
> 
> [Severity: High]
> When this_vecs exceeds nr_masks, does copying the full mask into the
> trailing vector slots collapse all CPUs onto the last hardware queue in
> blk_mq_map_hw_queues()?
> 
> This happens under isolcpus=managed_irq whenever a set requests more
> vectors than the number of housekeeping CPUs, such as via a driver
> affd->calc_sets callback (e.g. nvme_calc_irq_sets()) or via the new
> max(minvec, ...) floor in irq_calc_affinity_vectors().
> group_mask_cpus_evenly() returns nr_masks equal to the housekeeping CPU
> count, and the second loop assigns the full housekeeping mask to every
> remaining vector j >= nr_masks.
> 
> In blk_mq_map_hw_queues(), each queue maps its affinity mask in order:
> 
> block/blk-mq-cpumap.c:blk_mq_map_hw_queues() {
>     ...
> 	for (queue = 0; queue < qmap->nr_queues; queue++) {
> 		...
> 		for_each_cpu_and(cpu, affinity_mask, constraint) {
> 			qmap->mq_map[cpu] = qmap->queue_offset + queue;
> 			cpumask_set_cpu(cpu, mask);
> 		}
> 	}
>     ...
> }
> 
> Because the padded vectors cover every housekeeping CPU, the final vector
> (this_vecs - 1) overwrites qmap->mq_map[cpu] for all housekeeping CPUs
> (and subsequently all isolated CPUs), leaving queues 0 .. this_vecs - 2
> unused.  In addition, on architectures using the generic IRQ matrix
> allocator, irq_matrix_reserve_managed() reserves a vector slot on every
> CPU in the mask, so each excess vector consumes a vector on all
> housekeeping CPUs instead of one group.
> 
> Wrapping the excess slots across the grouped masks (&result[j % nr_masks])
> would keep each excess vector scoped to a single group.

Acknowledged.

Instead of padding excess vector slots (j >= nr_masks) with the full
housekeeping mask, we will wrap them across the generated housekeeping
masks:

        for (j = 0; j < this_vecs; j++)
            cpumask_copy(&masks[curvec + j].mask, &result[j % nr_masks]);

This keeps each excess vector scoped to a single housekeeping group,
prevents trailing vectors from overwriting every housekeeping CPU's queue
mapping in blk_mq_map_hw_queues() and avoids reserving a matrix slot on
every housekeeping CPU for each padded vector.


-- 
Aaron Tomlin
