Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973545;
	b=tcp0AdvDSg2979BPtWMjafAPJdaCqLyMT5Q4majlInz1zipe1Nt2AyCTY7Lw8gbJSffn
	 HNZjHAC/KaTVfChuYLAxEatBuS5cjsZjOfvKBq4NNnUAMP+617xtaN67ny+XH8z6gOybo
	 IT0e5HR7+yC6LBfLEBAGPBCL4KVvN2/bRSmVA5FZYwmg4hRQd/O80C3kkcBu5HEj99p+c
	 yVvS206w9UdJ44XlXv9CdFq8sWPEP/Oz488o5EN+0evpZYc4eZgw0Ty2KOx/1Anp1eucL
	 KrulhHm76FQKJCgtHH0UabSg+Yc7XZLs7EvohSlOLLmjvKaoKK9IJ867B5DSEYw+20Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973545;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P4K6GGJGtdU37hEgulaK0pb0uh6JU4l9LsH5x1dV84k=;
	b=I8KtYQrQGnwSL3QyvWFdUMcwzIzPguQxKeNiymQlQa9XeqmjY/w3aS8Xy58Wz+7NoKnl
	 o8XsKzUbEcOyHJfl/M9mhKRkX1ZiddVh92QRNFsrilQR+WI5MSrvUwEIby4cUOg0ebYlj
	 m4LdmfS6MZ7mWue40exjDNgu7RzqSVSKe+NAZ9Vx4yyimcbhiI6g5jvVTcylLpbCsz4/K
	 kOvhtrAk/hcKM6zBoj+kb2RVtbbLVdzezXTmcUW5PyHDL1BsXmZuC1HDOv+kUgoqYCFWO
	 tXkzRSx3txmSYNYbtzeeScj8bfZr2HxeE6GJrV2raxrDRQKgs9fieCk7elN67jsbJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=ZokV2mY6;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=0rnu+sI2;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B02B606A31C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 17:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B02B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=ZokV2mY6;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=0rnu+sI2
DKIM-Signature: a=rsa-sha256; b=ZokV2mY6q2Xm6lqHEdH4zwJ7MzWweltJvb6ATr6NUj+28YoS0VHCuPBULOQ1ulZ2NrHTmFJ53lns5Yj/7+Qyl3smuno/5+mcDD4ZfoGExZ2eTYuduenQclMdPQcdBcw7TAd0Lyfh/S8TjwTcJtUIrVLrigleshsHGm51hyqaxApzKA0rbg6WKLlBKPFQlgsL3HA5HspTz8GNcauJCEwsxmnxYvqEOkw4br0ZCVh6g9CQ10Tutn7EU+I2UGCoNNJkC4/AlizNbf5W4iDl3Fc5Z2cuDx6uR6SeSp96bigH2skbYl2L/fQOgy8ADgazV8Iyq4jrgzzNnMruAIIGkBCG+g==; s=purelymail3; d=atomlin.com; v=1; bh=yb30FZzmlJxXhILC/QKLPpa0A4qqHCE3YqS4tIBOcgU=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=0rnu+sI2d6zxKPExWPsvuzSBwV3Fqtiyfk0OxNiGc3i5SbHeLeRydTQ0W6QQHhe5AO1moTt2FR4hCj1sczVO51zONVkS471gP5a40TvHKXXo5r4y6Z+MbIqzoYCgp0UMWddKPEFYNLsiuVNO4Ye+3VPFRQmp77DEVfiPiRckr3uSOwOfBRxaZRqb4YhxKOFAuwp2gmoVvbjoriA2hls0nHF+DpGPv3QRe7Woxk+gj+5IK23IZI4U3DoyCbce0eHx5sviZpDIFxXPuTt9KmBA43kgD0zHm/XjfvLran/0ngl8QzYBgIVSn0cfXqQctGY0sRwxOImMnpRyTkzVumGjKQ==; s=purelymail3; d=purelymail.com; v=1; bh=yb30FZzmlJxXhILC/QKLPpa0A4qqHCE3YqS4tIBOcgU=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1855989391;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 29 Nov 2026 17:32:19 +0000 (UTC)
Date: Sun, 29 Nov 2026 12:32:18 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v17 03/10] lib/group_cpus: Add group_mask_cpus_evenly()
Message-ID: <kujbm5yrvim3ykr7juyebhtborzhq3fiyqgkheghzxs6uvnzun@7tkatqw2jfck>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129045436.255364-4-atomlin@atomlin.com>
 <sashiko-outbox-239378@kernel.org>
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
In-Reply-To: <sashiko-outbox-239378@kernel.org>

On Sun, Nov 29, 2026 at 07:33:25AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] lib/group_cpus: group_mask_cpus_evenly() duplicates
>   group_cpus_evenly()
> --
> 
> commit ea8c98b46f36bc22b6c75e4130661116efe0e69c
> Author: Daniel Wagner <wagi@kernel.org>
> 
> lib/group_cpus: Add group_mask_cpus_evenly()
> 
> This commit introduces group_mask_cpus_evenly() to distribute a specific
> caller-provided CPU mask evenly across groups using a two-stage present and
> non-present spreading pass.
> 
> > diff --git a/lib/group_cpus.c b/lib/group_cpus.c
> > index b8d54398f88a1..75bd082e00bf4 100644
> > --- a/lib/group_cpus.c
> > +++ b/lib/group_cpus.c
> > @@ -563,3 +563,113 @@ struct cpumask *group_cpus_evenly(unsigned int numgrps, unsigned int *nummasks)
> >  	return masks;
> >  }
> >  EXPORT_SYMBOL_GPL(group_cpus_evenly);
> > +
> > +/**
> > + * group_mask_cpus_evenly - Group all CPUs evenly per NUMA/CPU locality
> 
> [ ... ]
> 
> > +struct cpumask *group_mask_cpus_evenly(unsigned int numgrps,
> > +				       const struct cpumask *mask,
> > +				       unsigned int *nummasks)
> > +{
> > +	unsigned int curgrp = 0, nr_present = 0, nr_others = 0;
> > +	cpumask_var_t *node_to_cpumask;
> > +	cpumask_var_t nmsk, local_mask, npresmsk;
> > +	int ret = -ENOMEM;
> > +	struct cpumask *masks = NULL;
> 
> [ ... ]
> 
> > +	cpumask_copy(local_mask, mask);
> > +
> > +	/*
> > +	 * Grouping present CPUs first. We intersect the provided mask with
> > +	 * cpu_present_mask to ensure that we prioritise physically
> > +	 * available CPUs for the initial distribution.
> > +	 */
> > +	cpumask_and(npresmsk, local_mask, cpu_present_mask);
> > +	ret = __group_cpus_evenly(curgrp, numgrps, node_to_cpumask,
> > +				  npresmsk, nmsk, masks);
> > +	if (ret < 0)
> > +		goto fail_node_to_cpumask;
> > +	nr_present = ret;
> > +
> > +	/*
> > +	 * Allocate non-present CPUs starting from the next group to be
> > +	 * handled. If the grouping of present CPUs already exhausted the
> > +	 * group space, assign the non-present CPUs to the already
> > +	 * allocated out groups.
> > +	 */
> > +	if (nr_present >= numgrps)
> > +		curgrp = 0;
> > +	else
> > +		curgrp = nr_present;
> > +	cpumask_andnot(npresmsk, local_mask, npresmsk);
> > +	ret = __group_cpus_evenly(curgrp, numgrps, node_to_cpumask,
> > +				  npresmsk, nmsk, masks);
> > +	if (ret >= 0)
> > +		nr_others = ret;
> 
> [Severity: Low]
> Could group_cpus_evenly() simply call group_mask_cpus_evenly(numgrps,
> cpu_possible_mask, nummasks) instead of duplicating the allocation,
> two-stage spreading, and cleanup logic?  Since cpu_present_mask is a subset
> of cpu_possible_mask, passing cpu_possible_mask as mask produces the same
> two-stage distribution.

Agreed. Since cpu_present_mask is always a subset of cpu_possible_mask,
passing cpu_possible_mask to group_mask_cpus_evenly() yields the same
present-first, non-present-second two-stage partition while removing the
duplicated setup and teardown paths.

I will fold group_cpus_evenly() into a wrapper around
group_mask_cpus_evenly(numgrps, cpu_possible_mask, nummasks) in the next
revision.


Kind regards,
-- 
Aaron Tomlin
