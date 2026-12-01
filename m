Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155699;
	b=Ny2KvDgNetUmLyDdMEqNXPdqWLf4PSkcoA/ujwFmbWtCzhFsqWkPdgi/V7ScRswVRjQn
	 JTWdKz+9Jzh5zvHj1I92xtV3s/Rrqx+QaWulsjdYeLz+KZl7ZgnPriFFsj+ZKB8wcsWw7
	 JbsuyN4FoMK07fa+2jQIE+SmYLQ8JXTvoLQzIH4s+IkH4G+I1MieiPJ9RgM8dSb0R82i8
	 z5vhzOL4FQvZYE4Eiyrn1kfa6OZNRuG6ME5vRV4kCRMMmh50snHgOA7YtzRnwOcDfUl9t
	 T3ZCyxLT58+GHftuJ12NqHhfSiR9+/HxeNWWZm4aJCgZoPXhLFILMHZedrLBGH9kwbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155699;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RJ0N0AdypkWhtBymC5zhhQSejoIgMquIilLPxWdsP4s=;
	b=P6L0NRxTGfpin04I7GvHDZdz+yf3pXyP+nzhGDfwjH8moOw383C9xBn0YEPi7YFmOvyO
	 kW4CbJKG3KHmg8hsXjD+OH5bIqYSMdN3DvvJqSPaL10bEUa2yMgY+6nR+j/2vGHRS1/xf
	 GnStvqIYdqTlGuadAqIeDnHVI2gaG29wfPzyegrt9fB11eK3ARyYSJNoMD4o8NUqRVr9b
	 oUPnWv7Hthg/yi6RG/lfgeeC6n0Do2YnHWLQgfya+RybW+231zH/OXqykU4SiWGOBeYXU
	 Osas7+YQeG7+Ggi4PNr7pUW9kPAEcxsTeayIeZk3lAGNK1qAuM8b+/iFcT4a9Z/WJnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=F2VjKZEG;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=e5sWbRNQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A70606A333
	for <linux-scsi@vger.kernel.org>; Tue,  1 Dec 2026 20:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A70606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=F2VjKZEG;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=e5sWbRNQ
DKIM-Signature: a=rsa-sha256; b=F2VjKZEGmLKjo9jssTunTlcYTjj781LM8u8xPHQxopyy9d7IE57CWSFZj2/oYCR9ZTcsxRXjxfwyMLZIwjHl+4ZKOciKLoX5Ankjy9cwaIEPg5KnYNh6aw6u5ZikjxnwiQZktu2FV8+sHCgFnKSf+/bTqCayTwKqMY6roC+PxNmc+FYBYvZBVlWXrTRKHr8LcjHS1JI75BgR+oTbIuoEkP4phuBKaZ/V9jQMfwiXfmNn0GutxMv5xufp+cJqRHc2Ct3MyoHg9gzN+c0sV2+0i53YjZU7HFRZwMCzOIONMsywzjHNE9ZetkZWVXyJaw7NroDRZ/WBfSpe02/hxiEKlA==; s=purelymail3; d=atomlin.com; v=1; bh=v/6haMUhna4J7MV831NvKIRvXaUJ/LtoaX201AQwlAg=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=e5sWbRNQ/eIcp1gbzitWBdg9OpKyhGM3P4vXEyv5VFTLHzQW6YU1RFYS6GqWJ5Wcj38uQjLbR+dOavd+ZoXuRzM7lmAB8iqLIQy+pj88tT/Dii/bDDPjG3YDXWLXb5L4Hiw7c5ZPgVCBfusWLXfJoUsJW6QCIDk3UDgAYtk5CD3wc6B/82ZCSpC7C3gOrTDl/KKXTy8mZfoCN39uIMLfsLtpfYe/q5yRx3S7EAG49Qv3QfKg3IFdiXAfeGOH+KQTjyFeKTEbJu5u/xjPXHS5Kv/Bcl4kLCHiqWGKNkV3hvOWG4BhdU2GgnAAcxqXPG6TOY68SfVJlwdwsxI26VfW6w==; s=purelymail3; d=purelymail.com; v=1; bh=v/6haMUhna4J7MV831NvKIRvXaUJ/LtoaX201AQwlAg=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1922464207;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 01 Dec 2026 20:07:35 +0000 (UTC)
Date: Tue, 1 Dec 2026 15:07:34 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Ionut Nechita <ionut.nechita@windriver.com>
Cc: James.Bottomley@hansenpartnership.com, aacraid@microsemi.com, 
	akpm@linux-foundation.org, axboe@kernel.dk, bigeasy@linutronix.de, chjohnst@gmail.com, 
	corbet@lwn.net, dwagner@suse.de, eperezma@redhat.com, frederic@kernel.org, 
	fuse-devel@lists.linux.dev, gmaglione@redhat.com, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-scsi@vger.kernel.org, marco.crivellari@suse.com, miklos@szeredi.hu, mingo@redhat.com, 
	mkp@kernel.org, mproche@gmail.com, neelx@suse.com, nick.lange@gmail.com, 
	peterz@infradead.org, radu@rendec.net, rishil1999@outlook.com, sean@ashe.io, 
	stefanha@redhat.com, steve@abita.co, tglx@kernel.org, tom.leiming@gmail.com, 
	vgoyal@redhat.com, vincent.guittot@linaro.org, virtualization@lists.linux.dev
Subject: Re: [PATCH v18 0/9] blk: honor isolcpus configuration
Message-ID: <h6e76rdcy467vhznqyo6z7k7j4uvcuxgt7yvsdzrw6i3m4coo6@hojeulq4c7uy>
References: <20261130212830.373057-1-atomlin@atomlin.com>
 <20261201132056.41555-1-ionut.nechita@windriver.com>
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
In-Reply-To: <20261201132056.41555-1-ionut.nechita@windriver.com>

On Tue, Dec 01, 2026 at 03:20:56PM +0200, Ionut Nechita wrote:
> Hi Aaron,
> 
> Tested v18 on top of 946d9ed1aa02 in QEMU/KVM (4 vCPUs in 2 sockets,
> NVMe + virtio-blk, isolcpus=managed_irq,2-3), every patch built and
> booted, plus the full series with lockdep:

Hi Ionut,

Thank you for the thorough testing.

> - With the whole series no queue interrupt lands on an isolated CPU,
>   and with 9/9 neither does an admin / config vector (before 9/9
>   nvme0q0 and virtio0-config were still effective on CPU 2).
> - The new hotplug rules in 5/9 behave as described: offlining CPU 1
>   while isolated CPU 2 (same hctx) is online is refused; after
>   offlining 2 first it works; onlining 2 while its hctx has no online
>   housekeeping CPU is refused and rolled back; after onlining 1 it
>   works. No lockdep splat in these paths.
> - Reads from isolated CPU 2 (3 x 20000 O_DIRECT per disk): p50 24 us
>   (NVMe) / 20 us (virtio-blk); CPU 2 gets ~1 IPI per read and no
>   device interrupt.
> 
> The IRQD_AFFINITY_SET hunk you added to 9/9 looks right to me; it
> makes the platform IRQ path behave like alloc_descs(). I could not
> test that path here (QEMU x86, PCI/MSI-X only).
> 
> Two things I noticed while testing:
> 
> 1. Bisectability: with 4/9 applied but not 7/9, nr_hw_queues follows
>    the housekeeping CPUs while the managed vectors are still spread
>    over all CPUs, so each device ends up with a single active hctx and
>    nvme0q2 / virtio0-req.1 fire on isolated CPUs for 4/9..6/9. With
>    7/9 moved before 4/9 (1-3, 7, 4-6, 8, 9; it applies cleanly) every
>    step from there on has no queue interrupt on an isolated CPU.
> 
> 2. NUMA locality: with 8 CPUs in 2 nodes and isolcpus=managed_irq,5-7,
>    CPUs 6 and 7 (node 1) are mapped to the queues of CPUs 1 and 3
>    (node 0) although CPU 4's queue is on their node.

Good catch, this could be improved. Spreading unassigned isolated CPUs
globally across active_hctx not only causes unnecessary cross-NUMA traffic
when a node has local housekeeping CPUs, it can also cause
blk_mq_hw_queue_to_node() to misattribute an hctx's NUMA node if a
lower-numbered isolated CPU from another node is mapped to it.

Preferring local-node active queues first via cpu_to_node() and falling
back to global active_hctx only when a NUMA node has no online housekeeping
CPUs is strictly better.

I think it is best to address this now. I will update the unassigned-CPU
mapping in both blk-mq and virtio-fs to take NUMA locality into account.


> For the series except 6/9 (virtio-fs not exercised here):
> 
> Tested-by: Ionut Nechita <ionut.nechita@windriver.com>

Thanks again!

Kind regards,
-- 
Aaron Tomlin
