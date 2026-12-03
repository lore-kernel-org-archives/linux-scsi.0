Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283766;
	b=AsKRkTOZd2dJLgMS2TGKOPSZx5LiIAQCe5f6pkyneUa/bG7uo4ywU1aOCm1/oVH8ADwV
	 v+ClfJk59d9q+cMnDQED6g0fBZPyoTaDlYv8cgv6yU9Zj6t56onARmJWpa9klFFAI5WKy
	 53lo5oKrIRlhpVzAkOe7jJldAKm+ZaV8hXTeh9a1Fh54XzFK/dsecR5QOHqyA/JE6Qfeo
	 9UiLF6Ce1Qw9IfYE7IYOt5vP0JXYCo8ZfLtkdAHFyl/jabNuMmu7eOZyoOTgJO7zc8yJj
	 8TBAuuiMsUA5zD+swmQpLTQ4y+lr1Sfrk6GcpmpD3l1BeAjnu1E502QVyBLGqDGUBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283766;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=WyV2jSdvHTmACbWNUdMQ6/kKcVo0c7x8Onhu7XaD3ro=;
	b=waSzN6pU40tXB9FV5nzbHwx8m9J6O2SQ9wSfnjAyD+GXfUrneFzA5V8jJGUN4cI12bOS
	 Ddoelh3+TV/n4V3RiBYYngImdrRI5pHQm6G6jj6fFomDUplMNrz8jP6M4iarryIQakA6o
	 bvAxBXcAy29R8BVGOSYZAEoKHaBlQUvz49N4rL3lb5ulFupAaLOuSOYG1McEHBGJyldaK
	 DOVkKnQpYOMkogwS9NtThMPy6FAdw66lvrgUFlOZQN0FlLSd2B6oiz+QJihGweaTmwT4W
	 WF+nkTVzrKJwqmpGyEmudZXE/4GQZ/VEn3+R72X13cFE0Inxe/FNFSTaJOCzR/p1OQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DIkIktUD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f+VXVrOZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DlhkETBt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=azmhb4Dv;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE955606A32D;
	Thu,  3 Dec 2026 07:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE955606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DIkIktUD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=f+VXVrOZ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DlhkETBt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=azmhb4Dv
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5A06534C58;
	Thu,  3 Dec 2026 07:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283763; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyV2jSdvHTmACbWNUdMQ6/kKcVo0c7x8Onhu7XaD3ro=;
	b=DIkIktUD7Fvm2kl0mSLEbv2mSN9IOrHcR/5l/Du007aO1KcZ6imlrdbr/X8iluamCEiyML
	oLHajC3RgIL8j4pou4c4CqtueVdnkEQI25ratk4/XLlJXGeYqqPCh3ssdU6UKOPsckYHLw
	mETlX1O8RmnRP2vFyrDQNcoM57nK3jc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283763;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyV2jSdvHTmACbWNUdMQ6/kKcVo0c7x8Onhu7XaD3ro=;
	b=f+VXVrOZOBac4pLSqKCsgSIex7dlSf7FA7g9SNsLPxkDfTeUlbwj3cDiocTxyQOVOpO2mm
	Gf8EPNjhjpHF6YCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=DlhkETBt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=azmhb4Dv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796283762; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyV2jSdvHTmACbWNUdMQ6/kKcVo0c7x8Onhu7XaD3ro=;
	b=DlhkETBtt404cSsk0HFLV2xQrJpq3FiaiBFCNxXCGOeyXAquJpOyOwHgiNn/tZVSx+ZmWQ
	Bs47ujsmkoJ2NHplCiLHeV14mZb0ZvGpFP2HDTzif/tfi5ABFQJT4MdIS9twOJ8J6IVvO/
	ZVpcoFS32KdQh2mH7F7NQAzeIbJw/BA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796283762;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyV2jSdvHTmACbWNUdMQ6/kKcVo0c7x8Onhu7XaD3ro=;
	b=azmhb4DvWuJlw+UCZMoirCQMQlKLwpT3E/INcepccO9CXUw2771bVKM5xKN6tFZDLN8T8C
	4ta0soBTe/r3PXCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 412B41348F;
	Thu,  3 Dec 2026 07:42:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1uENBnEdEWtocQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 07:42:41 +0000
Message-ID: <81bc8c2e-8b96-40b3-8439-02100a330243@suse.de>
Date: Thu, 3 Dec 2026 08:42:40 +0100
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
Subject: Re: [PATCH v17 05/10] blk-mq: use hk cpus only when
 isolcpus=managed_irq is enabled
To: Aaron Tomlin <atomlin@atomlin.com>, axboe@kernel.dk, tglx@kernel.org,
 aacraid@microsemi.com, James.Bottomley@HansenPartnership.com,
 mkp@kernel.org, frederic@kernel.org, bigeasy@linutronix.de,
 gmaglione@redhat.com, vgoyal@redhat.com, stefanha@redhat.com,
 miklos@szeredi.hu
Cc: dwagner@suse.de, eperezma@redhat.com, tom.leiming@gmail.com,
 ionut.nechita@windriver.com, corbet@lwn.net, vincent.guittot@linaro.org,
 mingo@redhat.com, peterz@infradead.org, radu@rendec.net,
 akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, chjohnst@gmail.com,
 neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com,
 marco.crivellari@suse.com, rishil1999@outlook.com,
 linux-doc@vger.kernel.org, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, virtualization@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129045436.255364-6-atomlin@atomlin.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261129045436.255364-6-atomlin@atomlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5A06534C58
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[37];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,redhat.com,gmail.com,windriver.com,lwn.net,linaro.org,infradead.org,rendec.net,linux-foundation.org,abita.co,ashe.io,suse.com,outlook.com,vger.kernel.org,lists.linux.dev];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	R_RATELIMIT(0.00)[to_ip_from(RLa69n94r1o5e7q6w56nwf4kxm)];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,windriver.com:email,suse.de:dkim,suse.de:email,atomlin.com:email]
X-Spam-Score: -12.00

On 11/29/26 5:54 AM, Aaron Tomlin wrote:
> From: Daniel Wagner <wagi@kernel.org>
> 
> Extend the capabilities of the generic CPU to hardware queue (hctx)
> mapping code, so it maps housekeeping CPUs and isolated CPUs to the
> hardware queues evenly.
> 
> Example mapping result:
> 
>      16 online CPUs
> 
>      isolcpus=managed_irq,2-3,6-7,12-13
> 
>          Queue mapping:
>                  hctx0: default 0 2
>                  hctx1: default 1 3
>                  hctx2: default 4 6
>                  hctx3: default 5 7
>                  hctx4: default 8 12
>                  hctx5: default 9 13
>                  hctx6: default 10
>                  hctx7: default 11
>                  hctx8: default 14
>                  hctx9: default 15
> 
>          IRQ mapping:
>                  irq 42 affinity 0 effective 0  nvme0q0
>                  irq 43 affinity 0 effective 0  nvme0q1
>                  irq 44 affinity 1 effective 1  nvme0q2
>                  irq 45 affinity 4 effective 4  nvme0q3
>                  irq 46 affinity 5 effective 5  nvme0q4
>                  irq 47 affinity 8 effective 8  nvme0q5
>                  irq 48 affinity 9 effective 9  nvme0q6
>                  irq 49 affinity 10 effective 10  nvme0q7
>                  irq 50 affinity 11 effective 11  nvme0q8
>                  irq 51 affinity 14 effective 14  nvme0q9
>                  irq 52 affinity 15 effective 15  nvme0q10
> 
> In this scenario, the system has 16 online CPUs with 6 isolated cores
> (2, 3, 6, 7, 12, and 13) and 10 housekeeping cores (0, 1, 4, 5, 8, 9,
> 10, 11, 14, and 15):
> 
>      1.  Queue allocation and ownership
> 
>          Rather than allocating 16 hardware queues, the block layer
>          allocates only 10 hardware contexts (hctx0 to hctx9),
>          corresponding strictly to the 10 housekeeping CPUs. The 6
>          isolated CPUs do not own dedicated hardware queues; instead,
>          they are mapped across the existing active housekeeping queues
>          (e.g. isolated CPU 2 shares hctx0 with CPU 0). This ensures
>          tasks running on isolated CPUs can still issue I/O without
>          restriction.
> 
>      2.  Interrupt routing
> 
>          All device interrupts, including the NVMe admin queue (irq 42)
>          and the 10 I/O completion queues (irq 43 to 52), target
>          housekeeping CPUs exclusively. When a task on isolated CPU 2
>          issues I/O via hctx0, the resulting completion interrupt (irq
>          43) fires on housekeeping CPU 0. Consequently, isolated CPUs are
>          never interrupted by device hardware, guaranteeing zero latency
>          disturbance for isolated workloads.
> 
> A corner case is when the number of online CPUs and present CPUs
> differ and the driver asks for less queues than online CPUs, e.g.
> 
>      8 online CPUs, 16 possible CPUs
> 
>      isolcpus=managed_irq,2-3,6-7,12-13
>      virtio_blk.num_request_queues=2
> 
>          Queue mapping:
>                  hctx0: default 0 1 2 3 4 5 6 7 8 12 13
>                  hctx1: default 9 10 11 14 15
> 
>          IRQ mapping
>                  irq 27 affinity 0 effective 0 virtio0-config
>                  irq 28 affinity 0-1,4-5,8 effective 5 virtio0-req.0
>                  irq 29 affinity 9-11,14-15 effective 0 virtio0-req.1
> 
> This corner case demonstrates behaviour when hardware queue counts are
> constrained (only 2 request queues) on a system with CPU hotplug (8
> CPUs online out of 16 possible):
> 
>      1.  Coarse queue grouping
> 
>          Because the driver requests only 2 queues, the 10 possible
>          housekeeping CPUs are partitioned into two groups: hctx0
>          receives CPUs 0-1, 4-5, and 8, while hctx1 receives CPUs 9-11
>          and 14-15. All isolated CPUs (both online cores 2-3, 6-7 and
>          offline cores 12-13) are mapped to hctx0 to share submission
>          capacity without allocating excess queues.
> 
>      2.  Isolation and hotplug protection in interrupt affinity
> 
>          Although hctx0 serves both housekeeping and isolated CPUs, the
>          resulting interrupt affinity mask for irq 28 (affinity
>          0-1,4-5,8) strictly includes only the housekeeping cores,
>          completely excluding isolated cores 2-3, 6-7, and 12-13.
>          Furthermore, for hctx1 (irq 29), whose assigned housekeeping
>          CPUs (9-11, 14-15) are currently offline, the kernel routes the
>          effective interrupt to an available online housekeeping core
>          (CPU 0), guaranteeing that interrupts never spill onto isolated
>          cores under any hotplug state.
> 
> Noteworthy is that for the normal/default configuration (without
> isolcpus=) the mapping will change for systems which have non
> hyperthreading CPUs. The main assignment loop will completely rely that
> group_mask_cpus_evenly to do the right thing. The old code would
> distribute the CPUs linearly over the hardware context:
> 
>      queue mapping for /dev/nvme0n1
>              hctx0: default 0 8
>              hctx1: default 1 9
>              hctx2: default 2 10
>              hctx3: default 3 11
>              hctx4: default 4 12
>              hctx5: default 5 13
>              hctx6: default 6 14
>              hctx7: default 7 15
> 
> The assign each hardware context the map generated by the
> group_mask_cpus_evenly function:
> 
>      queue mapping for /dev/nvme0n1
>              hctx0: default 0 1
>              hctx1: default 2 3
>              hctx2: default 4 5
>              hctx3: default 6 7
>              hctx4: default 8 9
>              hctx5: default 10 11
>              hctx6: default 12 13
>              hctx7: default 14 15
> 
> In case of hyperthreading CPUs, the resulting map stays the same.
> 
> Signed-off-by: Daniel Wagner <wagi@kernel.org>
> Tested-by: Ionut Nechita <ionut.nechita@windriver.com>
> Co-developed-by: Aaron Tomlin <atomlin@atomlin.com>
> Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
> ---
>   block/blk-mq-cpumap.c | 184 +++++++++++++++++++++++++++++++++++++-----
>   1 file changed, 166 insertions(+), 18 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
