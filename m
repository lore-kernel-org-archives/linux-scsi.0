Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032430;
	b=42XLnsPLjppzptlcu4FmL23i/rG4mD8aegp8B+lzx36NzVcwWR1K4qXh+7NvVptf++kg
	 jp2txOBvh9gozMFgNwy7HJarCv+3xj9xNWy4iD99V2vuEif87xGGki7d23LP134DFLplP
	 i8on3aAl9CstwIIulUaha/aDjOpRvrWc/wkAFQ1y6vfCRxwRRjCIfjmni8fx/oELxB+BG
	 Ld9QEJGanimvwL70Fcyi8yMH/GiyDHmYLpGz3mv1wQPrgmr8FRcHojn6meqxrPikM8Yea
	 RD2BJKY6vlUvNNGqoOvuE/mU2Mx5g/PV3giADgsNUGTIKaEEWNkHNjfNdSye94lM0fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=l3bK9cge5PgLY1yVZ2MUKSFgHLK6NV2Bj5MSk1oUdLkWxtbkgqc2ZpvgyRjIM6r30OzD
	 4Nki/AGgJFlpRU3xtVNASMw+f4qbBwM8MPyMJMMoXZb4WEm7ASrYMO6yMIzZvR/NJqvKO
	 eFAU2Wzlfms0qiHrdCOwiULcnnrjXEzCiCtbSi495TetMSjLWgUBuHQ1ukAOROqN6viDF
	 q+l4k8M+mk4UYx1AX7n3vkqUjFwunOQd8LGDzFfQWX6jvFe8lDohTejr44bC1gN0/EvB6
	 9W6uNJdCuk9S4u7KjwHz+EctEmdBiPorvYdfX2xWQoIyorqMnZnR6blGSAK2RnnKsWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA3A606A686
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA3A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d21051042so681309166b.0
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 01:53:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032427; cv=none;
        d=google.com; s=arc-20260327;
        b=oIhPP2zH6SZQS68ujrdlDIytMyM1z7jCCVyyHWhhgin67DAU31sT+D7lDqVysIdxzJ
         j46Qai8bmd2SZt3BK47WGM2Wq3vRfBG1xOpiXFcySG75/usb+Z2g2FIWHp3hx9nwSAPT
         DS/9O2M4bHihM/nFaTeLeGmtcRICanrw3lMStOVXeLkmqtHFv2lYkqR3NvyKUXb66mrL
         i1zchY1fMkNj6rDz4o+fRWAiUDPKGVClzSkbofHJtzSxyi1WyjIHp1QjBOkZ4EzcTqBZ
         y1xmkGeXYFBkW8G04fy7YyVlcxTIV8eEKQ/UNOagletydwo9YA5bLvmX1jh/hCPRhgRc
         N7TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=TlDafho1Pv0/8Wwxn5Ualw+TOd59Pl83PzacNu2n2uA=;
        b=iCvGtGfeZZjDeigDhGzhfqpWnHR2FajJxkZPCfghjpRd5rnU3K0325YTtm/wnBOXLj
         Frk00THptIoSaZL9Up6CaSyIqyL222RsOm8UkWIDXmb6K5/U6GnPuw76hgYErubJAaD7
         v4JKvtb08TRwy4k9gxFkeLxxxZWzZ1ENonbJ+VUoo5rOQisOzcuhsITn4MvA0nl5H52V
         6VyCS0IX5nOAyY9SGXkBorDO3czqoBkldAhIex2g70XK07KvjMG8my98xmNM237IRqos
         w8CnGnlCEybfFEcBNzw1MoeTfWHUCCkKrpeyH++bzql8ridJ2oXRAHu6vaCDSx8qjziH
         qA9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032427; x=1796637227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=CNGYYh5rd5bK50exzlEvYEVOdkxz2T8Isfws4Sj+YeqzrwQMMy3nEJtZA5hcgy9kVG
         0QmMNRldDozQ4TlOaSFvpl7Cd+t8Ss3b5+aMGObYM701tojuTRcyr6eUEGWcd0yiH4fz
         3RWrHgD6+d8lH3MrfVheo0E5HtGzZpzAp1LF1TLFNMFINzxbcwLCFgz1XePxOdR/uV1a
         ZTeOXJdxkQzCCXV42ldaPmf8SeKpgedP60mLvMr7dOZ1xvPKta6Dxe+AZdK28E8KSfpl
         x7Ipn0DUkTJgeCh6LWl921kR9OncZOUIYc3RrN0/VlsXVWMb9vSPVxgLreqZKi7j0tF1
         eI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032427; x=1796637227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=mq9qGxOOHYY6pj48nqALDc/WBe0Zb7JLqSw/95UX48TxKHWuC62GRFi6fsqrYpT828
         qSyGom8czNkjtkvsZPDN/3ymIG+HJj8n6aTQAeRRgF1bhV1pYuMPppY1de/4ZkCG7+zi
         2iUE+siPadYiURkJBjEDBq+J2RaZepNYHBkbhO0/fZkioTocFhZ9oWuKiht5VX4pPnnL
         CBg+Zmu5P29sW9+VfWoU2VA2S7M1WQ451xp9BZGaiN6CmJfZrzkFcVeUHLQs6fuEhz+J
         TdMNeKJXH4VH6u4e1Y8gz4CZXZTQl9wuZ9STw+aWB8lEjqoHsp6iK7Ew4x9mrAQJc0Fc
         K5oA==
X-Forwarded-Encrypted: i=1; AL+hErGZL+TTR3/u1k5B69BlgtASG+D9t1yHGwh8DS7LqWwCyYAdm18mBwjujxInlXMtq/e/5UxEUHLeLb6u@vger.kernel.org
X-Gm-Message-State: APuU4Z+NkE3J5/BJEVqTLSAnEohRyCSwgnXJTjWqsKcEqNUKaOArpW8q
	iCg/lcPEu8iJcsokFxKGDOZnsDvOlFY0yg3PYz11VVT/+lwHli4Ttp3AUJi5GGfRPyfL3kGQvzh
	lVFfu5DMoipnFVQME8idhHlh3ohW8lEWcF7otikTxJA==
X-Gm-Gg: AZFdTZdDD4cDIObYdWnqqtlHVSMaw++FYay6Tt2gFUG2x4DU1qtV/tEyieIIaqDz7gZ
	gg04oe0iRpZe9/U65JGwcT1VNeKeQdq4cJdcXekAIbR8s4fN/XNJSTz7bZbgc+XeyYS0vz/SFVZ
	8ssF6hYYymu4ySSK7H2WLPmjDhMbPhHfCOUUWZneOE0Ipn6XABJ3HX5FbFUv4Lpub3Pc4NzC9ZA
	0RMUGfLOHE2R2vhnxjGrO4HSwxfyxfp9WBhy+MLZfPL5meoid8XV2sRe3CTIUpUr01rbnbC7cGQ
	qN7a6ZGmROGWjtmfsEJPkZcK5ipDW/20grXrxQ7a5iIuC3+jbAxcTY5xvWQITl4EQVCsyLCJAtt
	jh+YCHPadX5cCxv1PT2gfV3oUJACN3LqUCfLiUFgqiE8VgUrgirUxYoRILL+jJCwonfsUfw==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
