Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005988;
	b=rEzULPnI8DUnA1tGv8gDX1Dp0pSS3XbNgp+42TOryNC+5IDGM3M8sgDGeKhF7CRPwub3
	 cpFL2ZAoWC4iLTW0sIVMIjVjJNpYWsQQ8YtDyxU25kWygzrkVhiGglWfkiiHzDkEWr+8v
	 oOAtmxP0wjsT7EcYS5SR7tRP9JvQX/PicxStbcnlAkb0j/hjIDWjyKbPOxXAH9y3CPX+2
	 6TnsJUQdzHI+/ebc19/+8oE618eqLmlrd7JbDPcu9OqK9a3fj8bdvGh7t7K9FK0m5MDT9
	 UAViVhTz/PwKcvOVFrImxk6kh2Sejfk8GFIblmf7FD8oSJ4z6qOGBvfTCHXa1E9G2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005988;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=htTgesRDt1OmYKq8AORSuG24xQUkLGAuI1L8BIxSKjQ=;
	b=hzKcrI+1zVTTB8WjUw9/2ngfI6vy4U0OLI+0/dF+GrrKVy2CcvbEdUFxx6RFp6PCZx/f
	 DQ38c9OMRIZUza1aaNezRzppPN+JurYDVSEplXhbCIh/3q4K4Q2IonAsa/HQ2+sTmGuMF
	 SkFT9c7DRRsSasmHcThmSGzcBJeX28PAqe9kGeMlQiFLsTDTiXBjDwJprh0jeydDAyOfB
	 28MmGI+9vgmr0PdihJdefyk8pb8st2VGG02YOghdKixE/mbwqivPjuTnaxwUjac4Ql+9J
	 RH2t7o7rZadjNZayhEur/WmCqTL02LJ/t1aeLFMNs03SjkdurYNXtNKefzlXYSuZmog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=wTRCAwHs;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CJyGdqTT;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42901606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 02:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42901606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=wTRCAwHs;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CJyGdqTT
DKIM-Signature: a=rsa-sha256; b=wTRCAwHsJJMTG1+EJrt16NLQW7d+5JS1z1A0b0jwOwV2tGdHz4cRPU5JizCva1ZRH/sj1SiYwUhqynq05jm+owCSc6z7HrkK7MD5BEVyC4SPGBMKs5T7ZByTWiwFdG0e2ELVzVTW4ClF/wCQNnzLdBbFOn2Idgj0T+iJGAOaIGt9NKqTuQqnV4NX6q84+Ad6rM3vJzzWg8PUimPY5mF71JBz9DA6x2bimAhT9ZSYM9PZcCh6n/oxZnLMEMGHVC8lBI0jzyHH28KayE8L+h8a+1dEPVhiLA2mX0oewtUeGmTdVBt+9GaocSBNPcMMXhxLXRaCzPAvggi1wFUSQcVp0w==; s=purelymail3; d=atomlin.com; v=1; bh=Cro7m/jU/5KbZJeeXZfLgYMsZ7Dp/zOtm+wZyUhEHJY=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=CJyGdqTTDV0RMq8SEZPUHn0wz3gh4uWXPtArvokUX2AoTD7LLZTs3ME5mSpYHpMRip/xEULl25L2QKfZlfgzQCCbITjmLxreuiBGpcCTXS4ewAVb9ZWPJIFyiTdGs3SaCSY6/KeuAwM5PTPkUxZyZHJq7DdGf62FVVvyIPH/1nVZdM/Q8PuF5bDOLz/NuYNBseXeGU/D5Pid9KqHOXq1ROIc+AvcT1DqOBZ0obyzgYJ0FLUl2dEMxRNjNF9ajXaD9yAXFIJhoCvCcgJYUX61WRah7WKQp2qmzXIaZANhOQDfLe8oGHhR0wYbwRdWEVIBzITwOtVOuRaH9X4ul8FF2A==; s=purelymail3; d=purelymail.com; v=1; bh=Cro7m/jU/5KbZJeeXZfLgYMsZ7Dp/zOtm+wZyUhEHJY=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 364831066;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 02:33:03 +0000 (UTC)
Date: Sun, 29 Nov 2026 21:33:02 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v17 10/10] genirq/affinity: Confine pre and post vectors
 to housekeeping CPUs
Message-ID: <dexsu6eufvcys7cx426je2626iannbyuzs6gfcopgoxvrce7iw@rdvrwcv4yric>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129072612.257915-5-atomlin@atomlin.com>
 <sashiko-outbox-239397@kernel.org>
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
In-Reply-To: <sashiko-outbox-239397@kernel.org>

On Sun, Nov 29, 2026 at 07:41:21AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] genirq/affinity: pre/post vector masks lost in
>   irq_update_affinity_desc()
> --
> 
> commit e45cd1796d752098cee854c7f5d5fc65f6221300
> Author: Ionut Nechita <ionut.nechita@windriver.com>
> 
> genirq/affinity: Confine pre and post vectors to housekeeping CPUs
> 
> When HK_TYPE_MANAGED_IRQ is enabled, this commit confines unmanaged
> pre_vectors and post_vectors in irq_create_affinity_masks() to the
> housekeeping cpumask (intersected with irq_default_affinity) instead of
> copying irq_default_affinity directly.
> 
> > diff --git a/kernel/irq/affinity.c b/kernel/irq/affinity.c
> > index a4bbcaafbe366..e1d64657a3c3d 100644
> > --- a/kernel/irq/affinity.c
> > +++ b/kernel/irq/affinity.c
> > @@ -16,6 +16,30 @@ static void default_calc_sets(struct irq_affinity *affd, unsigned int affvecs)
> >  	affd->set_size[0] = affvecs;
> >  }
> >  
> > +/**
> > + * irq_set_reserved_mask - Populate affinity mask for reserved pre/post vectors
> > + * @dst:	Destination cpumask to populate
> > + * @hk_mask:	Housekeeping cpumask for HK_TYPE_MANAGED_IRQ
> > + * @hk_enabled:	True when HK_TYPE_MANAGED_IRQ isolation is active
> > + *
> > + * Confine unmanaged pre/post vectors (e.g. the NVMe admin queue) to
> > + * housekeeping CPUs while still honouring irq_default_affinity when the
> > + * intersection contains at least one online CPU.
> > + */
> > +static void irq_set_reserved_mask(struct cpumask *dst,
> > +				  const struct cpumask *hk_mask,
> > +				  bool hk_enabled)
> > +{
> > +	if (!hk_enabled) {
> > +		cpumask_copy(dst, irq_default_affinity);
> > +		return;
> > +	}
> > +
> > +	if (!cpumask_and(dst, irq_default_affinity, hk_mask) ||
> > +	    !cpumask_intersects(dst, cpu_online_mask))
> > +		cpumask_copy(dst, hk_mask);
> > +}
> > +
> >  /**
> >   * irq_create_affinity_masks - Create affinity masks for multiqueue spreading
> >   * @nvecs:	The total number of vectors
> > @@ -65,7 +89,7 @@ irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> >  
> >  	/* Fill out vectors at the beginning that don't need affinity */
> >  	for (curvec = 0; curvec < affd->pre_vectors; curvec++)
> > -		cpumask_copy(&masks[curvec].mask, irq_default_affinity);
> > +		irq_set_reserved_mask(&masks[curvec].mask, hk_mask, hk_enabled);
> >  
> >  	/*
> >  	 * Spread on present CPUs starting from affd->pre_vectors. If we
> > @@ -104,7 +128,7 @@ irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> >  	else
> >  		curvec = affd->pre_vectors + usedvecs;
> >  	for (; curvec < nvecs; curvec++)
> > -		cpumask_copy(&masks[curvec].mask, irq_default_affinity);
> > +		irq_set_reserved_mask(&masks[curvec].mask, hk_mask, hk_enabled);
> 
> [Severity: Medium]
> Are the housekeeping-confined masks for pre_vectors and post_vectors
> discarded on the platform IRQ path?
> 
> Unlike alloc_descs(), which sets IRQD_AFFINITY_SET on every descriptor
> initialized from a struct irq_affinity_desc,
> devm_platform_get_irqs_affinity() applies the masks via
> irq_update_affinity_desc(), which does not set IRQD_AFFINITY_SET when
> affinity->is_managed is false:
> 
> kernel/irq/manage.c:irq_update_affinity_desc() {
>     ...
> 		if (affinity->is_managed) {
> 			irqd_set(&desc->irq_data, IRQD_AFFINITY_MANAGED);
> 			irqd_set(&desc->irq_data, IRQD_MANAGED_SHUTDOWN);
> 		}
> 
> 		cpumask_copy(desc->irq_common_data.affinity, &affinity->mask);
>     ...
> }
> 
> When a platform driver requests and starts an unmanaged pre/post vector,
> irq_startup() -> irq_setup_affinity() sees neither IRQD_AFFINITY_MANAGED
> nor IRQD_AFFINITY_SET and overwrites desc->irq_common_data.affinity with
> irq_default_affinity, allowing the interrupt to target isolated CPUs.
> Setting IRQD_AFFINITY_SET in irq_update_affinity_desc() to match
> alloc_descs() would preserve the confined mask on startup.

Thank you.

I will set IRQD_AFFINITY_SET in irq_update_affinity_desc() alongside
cpumask_copy(desc->irq_common_data.affinity, &affinity->mask) to match
alloc_descs(), ensuring irq_setup_affinity() preserves the
housekeeping-confined mask for unmanaged pre/post vectors on the platform
IRQ path.


-- 
Aaron Tomlin
