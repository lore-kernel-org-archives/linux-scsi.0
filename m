Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985154;
	b=zGqoADjWpULIbcKkpYTYutZ9yIl2p8LAtQAalIgYUu9C1mcsT17k0zHld54eV6cGVSeV
	 k1XF355CQW06X/RK88otlyiPqZcS+0KMHgOvYil/8D8KlymkxN+3MoLK+YJF5b+ah0dYZ
	 mfFDHrMNbr1gwrmOhPN7F7ef7TSLypoqU6ByjFVkUIoRE+biwzwbudL5FT8HcNmkS58Kz
	 vRqbVCaZwN4/digDWJ5wj6o9c9BSirSD5x+0On6CwSGqIuX/BWYvPrhXepZZvmW2DNIJO
	 kWAMc2CIWqPK5h2T2hYwZEwabNaOIP/+kaDuxm1Or2P7Qr4w0LhVeWdWy920xCUPXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985154;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tB5xYvdGuiPKaXYlZhSGPxFg0WTBwfQ458DGTV8Dct4=;
	b=lgqVx8cIoXiHlJnzSTh7jLjwqQVUhkwfJV8NapYluESJK6sgpgBlGKDdufwZ6ueyRMHV
	 yvLaf96/x0g5bevK7MM94frfSEL6YCsYqcKOHpFQm+yq1RCp2+wkAqkHRwu32CNpnh2nF
	 rlyRGyj1P6CH83Zc2fmLIAvPySyY3/zJTaSCe2NIs0zVizs7DezIRQCXiR8Pc864LrLwq
	 G4cbKA/jdw5QO4BeTPAUBQOxMoSFuytMj1pc2bBBrF6BjH0sLhnrEsXQKozAlp4pfN024
	 TpN17NrpRmPqFsA66Dcr27WeVcUiYWX0T/Qv5tP8zr3MY7MybZ8WinBMVkj0Xe+t/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=E2q3E1vj;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=FpAHP4lq;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D94606A31C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 20:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D94606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=E2q3E1vj;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=FpAHP4lq
DKIM-Signature: a=rsa-sha256; b=E2q3E1vji4deddxIbjCV5/32ekqV+6f/op/pWQSj/UPQQaN7pfOegaPf9xcvfHIPFJqHDjLrJinTdUYEdueLmx3IKpMp7QRkyrBrSkVCeQW/htGvseLXx1+87eqmuCUV/Gqs2LF9ywwr+ngdsYUitxlIT/C3bVw/vHDJT0at8agN90GUR552we2lTpwcwIcYS7n+qzNTn75lhUetP4R1kSV/dwgZ2Hip8ahIedgOAPvICZoUV1Sf/bm8vJSSeVJp9qDshuDCQuz7vZ6d7YtB+riYg1U89Fxjgw850XG6upTGH6jvDH0cF1CbP8DR2u6zmQLXP3ZXelPVr9b0rSP/7w==; s=purelymail3; d=atomlin.com; v=1; bh=L9vXlT1/Vgqq6Hp/EgIfnoBlwUO5X2Ulfl/nMR6icr4=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=FpAHP4lqfI0NK6paYjVNEwytw30+uskYW39chjn5b1wg3wVgR4HglOMc39nPRpYR1Zw9Jc/RQYOHV+EPXVAyv2eKMdUw4dKD7B8ZEB5cGSf9gLLHzwdpfiy9tucbsYdGngnhHAJwfxRKuVF67C4ha79ZyyQNjpM1QDiEmbjyBsDXZfiNEG2YJS67nDM4rmBy26aR/2DCovqoHTAw0dckW6Q9l4y8IOm9zxkp2a1rvvcDrLpoq76Fkw6f9pUK8hDb+MEkUg0HTNIk9lo3VufNOmemOpHkEzER9EAEyLQShHDajk/cR+wSm/nd/OREdOAGIw15AkN7cJdJDiOBUZwNvQ==; s=purelymail3; d=purelymail.com; v=1; bh=L9vXlT1/Vgqq6Hp/EgIfnoBlwUO5X2Ulfl/nMR6icr4=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2077753875;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 29 Nov 2026 20:45:50 +0000 (UTC)
Date: Sun, 29 Nov 2026 15:45:49 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v17 05/10] blk-mq: use hk cpus only when
 isolcpus=managed_irq is enabled
Message-ID: <ref3j5pr4hoyeqar3ybwoxdxv7qikqcsx6vh7vg4a6zc346yuj@g6z4apxnyyht>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129045436.255364-6-atomlin@atomlin.com>
 <sashiko-outbox-239409@kernel.org>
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
In-Reply-To: <sashiko-outbox-239409@kernel.org>

On Sun, Nov 29, 2026 at 07:58:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] blk-mq: offline housekeeping queues marked active in
>   blk_mq_map_queues()
> - [Low] blk-mq: commit message examples contradict blk_mq_map_queues()
>   behavior
> --
> 
> commit b027119b22c4d4a60567ed849ca88fa491e6c4b3
> Author: Daniel Wagner <wagi@kernel.org>
> 
> blk-mq: use hk cpus only when isolcpus=managed_irq is enabled
> 
> This commit restricts blk-mq queue counting and CPU-to-hctx mapping to
> housekeeping CPUs when isolcpus=managed_irq is enabled, and distributes
> remaining isolated CPUs across active hardware queues.
> 
> [ ... ]
> 
> >     A corner case is when the number of online CPUs and present CPUs
> >     differ and the driver asks for less queues than online CPUs, e.g.
> >     
> >         8 online CPUs, 16 possible CPUs
> >     
> >         isolcpus=managed_irq,2-3,6-7,12-13
> >         virtio_blk.num_request_queues=2
> >     
> >             Queue mapping:
> >                     hctx0: default 0 1 2 3 4 5 6 7 8 12 13
> >                     hctx1: default 9 10 11 14 15
> 
> [ ... ]
> 
> >         1.  Coarse queue grouping
> >     
> >             Because the driver requests only 2 queues, the 10 possible
> >             housekeeping CPUs are partitioned into two groups: hctx0
> >             receives CPUs 0-1, 4-5, and 8, while hctx1 receives CPUs 9-11
> >             and 14-15. All isolated CPUs (both online cores 2-3, 6-7 and
> >             offline cores 12-13) are mapped to hctx0 to share submission
> >             capacity without allocating excess queues.
> 
> [ ... ]
> 
> >     Noteworthy is that for the normal/default configuration (without
> >     isolcpus=) the mapping will change for systems which have non
> >     hyperthreading CPUs. The main assignment loop will completely rely that
> >     group_mask_cpus_evenly to do the right thing. The old code would
> >     distribute the CPUs linearly over the hardware context:
> >     
> >         queue mapping for /dev/nvme0n1
> >                 hctx0: default 0 8
> >                 hctx1: default 1 9
> >                 hctx2: default 2 10
> >                 hctx3: default 3 11
> >                 hctx4: default 4 12
> >                 hctx5: default 5 13
> >                 hctx6: default 6 14
> >                 hctx7: default 7 15
> >     
> >     The assign each hardware context the map generated by the
> >     group_mask_cpus_evenly function:
> >     
> >         queue mapping for /dev/nvme0n1
> >                 hctx0: default 0 1
> >                 hctx1: default 2 3
> >                 hctx2: default 4 5
> >                 hctx3: default 6 7
> >                 hctx4: default 8 9
> >                 hctx5: default 10 11
> >                 hctx6: default 12 13
> >                 hctx7: default 14 15
> 
> [Severity: Low]
> Do these two examples in the commit message match the actual mapping code?
> 
> In the first quoted example, both blk_mq_map_queues() and
> blk_mq_map_hw_queues() mark hctx0 and hctx1 as active in active_hctx
> because both receive possible housekeeping CPUs from constraint, and the
> unassigned-CPU loop then spreads isolated CPUs across both queues via
> find_next_bit_wrap() (mapping CPUs 2, 6, 12 to hctx0 and CPUs 3, 7, 13 to
> hctx1) rather than placing all isolated CPUs on hctx0.
> 
> In the second quoted example, blk_mq_map_queues() already used
> group_cpus_evenly() before this patch; when HK_TYPE_MANAGED_IRQ is disabled,
> constraint is cpu_possible_mask and group_mask_cpus_evenly() produces the
> same mapping as the baseline code.

So, the first example reflects the intended behaviour when active_hctx only
tracks queues that have at least one online housekeeping CPU. The second
trailing example is stale from an earlier revision of the series and will
be dropped from the commit message.

> 
> > diff --git a/block/blk-mq-cpumap.c b/block/blk-mq-cpumap.c
> > index 705da074ad6c7..d63c298010540 100644
> > --- a/block/blk-mq-cpumap.c
> > +++ b/block/blk-mq-cpumap.c
> 
> [ ... ]
> 
> > @@ -56,23 +77,92 @@ unsigned int blk_mq_num_online_queues(unsigned int max_queues)
> >  void blk_mq_map_queues(struct blk_mq_queue_map *qmap)
> >  {
> > -	const struct cpumask *masks;
> > +	struct cpumask *masks;
> > +	const struct cpumask *constraint;
> >  	unsigned int queue, cpu, nr_masks;
> > +	unsigned long *active_hctx;
> >  
> > -	masks = group_cpus_evenly(qmap->nr_queues, &nr_masks);
> > -	if (!masks) {
> > -		for_each_possible_cpu(cpu)
> > -			qmap->mq_map[cpu] = qmap->queue_offset;
> > -		return;
> > -	}
> > +	active_hctx = bitmap_zalloc(qmap->nr_queues, GFP_KERNEL);
> > +	if (!active_hctx)
> > +		goto fallback;
> >  
> > -	for (queue = 0; queue < qmap->nr_queues; queue++) {
> > -		for_each_cpu(cpu, &masks[queue % nr_masks])
> > +	if (housekeeping_enabled(HK_TYPE_MANAGED_IRQ))
> > +		constraint = housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
> > +	else
> > +		constraint = cpu_possible_mask;
> > +
> > +	/* Map CPUs to the hardware contexts (hctx) */
> > +	masks = group_mask_cpus_evenly(qmap->nr_queues, constraint, &nr_masks);
> > +	if (!masks)
> > +		goto free_fallback_hctx;
> > +
> > +	/*
> > +	 * Iterate directly over the generated CPU masks.
> > +	 * Calculate the final, highest hardware queue index that maps to this
> > +	 * mask. This skips all intermediate overwrites and safely evaluates
> > +	 * active_hctx only for queues that survive the mapping.
> > +	 */
> > +	for (unsigned int idx = 0; idx < nr_masks; idx++) {
> > +		queue = qmap->nr_queues - 1 -
> > +			((qmap->nr_queues - 1 - idx) % nr_masks);
> > +
> > +		for_each_cpu(cpu, &masks[idx])
> >  			qmap->mq_map[cpu] = qmap->queue_offset + queue;
> > +
> > +		__set_bit(queue, active_hctx);
> >  	}
> > +
> > +	/*
> > +	 * If the active_hctx bitmap is empty, attempting to route unassigned
> > +	 * CPUs will map them out-of-bounds. Fall back instead.
> > +	 */
> > +	if (bitmap_empty(active_hctx, qmap->nr_queues))
> > +		goto free_fallback;
> > +
> > +	/* Map any unassigned CPU evenly to the hardware contexts (hctx) */
> > +	queue = find_first_bit(active_hctx, qmap->nr_queues);
> > +	for_each_cpu_andnot(cpu, cpu_possible_mask, constraint) {
> > +		qmap->mq_map[cpu] = qmap->queue_offset + queue;
> > +		queue = find_next_bit_wrap(active_hctx, qmap->nr_queues, queue + 1);
> > +	}
> 
> [ ... ]
> 
> > @@ -109,24 +199,82 @@ void blk_mq_map_hw_queues(struct blk_mq_queue_map *qmap,
> > +	/* Map CPUs to the hardware contexts (hctx) */
> >  	for (queue = 0; queue < qmap->nr_queues; queue++) {
> > -		mask = dev->bus->irq_get_affinity(dev, queue + offset);
> > -		if (!mask)
> > -			goto fallback;
> > +		const struct cpumask *affinity_mask;
> > +
> > +		affinity_mask = dev->bus->irq_get_affinity(dev, offset + queue);
> > +		if (!affinity_mask)
> > +			goto free_map_software;
> >  
> > -		for_each_cpu(cpu, mask)
> > +		for_each_cpu_and(cpu, affinity_mask, constraint) {
> >  			qmap->mq_map[cpu] = qmap->queue_offset + queue;
> > +			cpumask_set_cpu(cpu, mask);
> > +		}
> > +	}
> > +
> > +	/*
> > +	 * Evaluate active_hctx after mapping to handle overlapping masks.
> > +	 * This ensures queues that were overwritten do not falsely pass validation.
> > +	 */
> > +	for_each_cpu(cpu, mask) {
> > +		queue = qmap->mq_map[cpu] - qmap->queue_offset;
> > +		__set_bit(queue, active_hctx);
> > +	}
> > +
> > +	/*
> > +	 * If no assigned CPU matches the constraint, the active_hctx
> > +	 * bitmap will be empty. Fall back instead of routing out of bounds.
> > +	 */
> > +	if (bitmap_empty(active_hctx, qmap->nr_queues))
> > +		goto free_fallback;
> > +
> > +	/* Map any unassigned CPU evenly to the hardware contexts (hctx) */
> > +	queue = find_first_bit(active_hctx, qmap->nr_queues);
> > +	for_each_cpu_andnot(cpu, cpu_possible_mask, mask) {
> > +		qmap->mq_map[cpu] = qmap->queue_offset + queue;
> > +		queue = find_next_bit_wrap(active_hctx, qmap->nr_queues, queue + 1);
> >  	}
> 
> [Severity: High]
> Can blk_mq_map_queues() and blk_mq_map_hw_queues() map online isolated CPUs
> to a hardware queue whose assigned housekeeping CPUs are all offline?

While all possible housekeeping CPUs in constraint must still be mapped in
qmap->mq_map so offline housekeeping CPUs have a valid mapping if brought
online later, active_hctx should only mark queues that have at least one
currently online housekeeping CPU.

I will gate active_hctx on cpu_online(cpu)/cpu_online_mask in both
blk_mq_map_queues(), blk_mq_map_hw_queues(), and active_vqs in
virtio_fs_map_queues(). So, unassigned isolated CPUs are only distributed
across queues backed by an online housekeeping CPU.


-- 
Aaron Tomlin
