Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514074;
	b=A//h85k+vO8jzg66alRFf8ux+CGaH+16YFTXmcx+zQzqTynAZGGK4jLAxRdt8I/KLI4S
	 vduEjhTOaHKhEIZRiCO07z/dRPIBcBCSDoUecd/p3XVjdeL9uy+ZjnuHwD/cBnRIYeryM
	 F5egDStLxmcRyP1HhwG/keEj/W/56T6RQuxEL2uX7CDu9Eob9/JDE2Qi0H4tFh9HNnNXe
	 joLKp0bd9R2fimIsM4Er2zOvAFRYLKmBIpHXHuVe2cuZ5ROocpt6ils8gojbCoUMXArM/
	 7ZX/Bb7SG3wI6WQoLvBDInjxesy/e6zJrYNkY1L26pUg8BOm/LbFi2UdSs3dUnQQf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
	b=F9rcp/cnPzSx+VbKvUTgI0egmW8I7Gxf5Jk0Srx8AERqRqcoF3Pe9qSaoNUjUUUksl9K
	 R/1uzxhpledcXwTfqZ4wGBJ0yLlHEzfja4FEIYXjdyNOOySLw+5ZtLYrh7mlumEg5ezj4
	 6WfRWzgXLM6Y08wSipMa1oj5EByJti8+5QwXt5t0y3f9PQL+B7R/kyA9fs5NYCkqwgaR3
	 slBmMTfl+dV2td5mbT5OSR0HP+wEZoPQhmPahZcv44YnV7vOUio9bP3IWbv0NcNXI2QeU
	 8ux4ScQFM2lnQbXOusSbWF/1FgWcLHCXKXQUE1IUvg1oP0LdJX6QJTIj/4bayFqBpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF9D606A682
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 03:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF9D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3371564a12.0
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 19:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514073; x=1799118873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=Oc94JMexqx9AbVr4os9JPY0NPuugrOMfANtppd+wd2rDZ4jrUbKlZ7SD95Yiv5ZLIp
         avrppUjFPT25h0MJ0liy1tIQQW+M+s6/3WNbQkFtMuttP1wbMw8TQfxkWhwQrri4tOuB
         yNN7hFM7RDVrZY1V8+EOiKwA2ZN5m9X8sLYLWfqXLSgJlRxVUejdt2WoBnXwsc1Oijnk
         qMaQAp8YVXxI64S1lZw2Z9+Vp1i5DKKolLwwMl5w2eZJ4F5U52VGUgUtl3UHFZZpmV7R
         X/JpUkXe3KTh72tn4Fxlo1Lm58IdVzilqbRn1e0IhBptuDto0o3lMT/cH1lqVa4iaUzE
         qv+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514073; x=1799118873;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=03Tlg8JfUZWb1SynvHKf27RhnDk+NIt3MBw2ozQ0xTygIemRko98B3i1/GfWwfMEOf
         bhz1c78XMaW0wG6acH/sGd1y36Wx35oV5mxmTj7J2CmvxsaUmVMPQofqnmW7UVoJPs58
         GUNSIkXDrtPVQiDM+k7j46O+pFnXFXsz34umzonuCAvtzOT1lAMNUCEB80fjXVihF42j
         1dN8tPfPHYzgBSHJ8NL2W1GxeiyXUqbxRMUc42SFeamoKOKjB8c/TxxcZNXLNpCp+T4r
         xE+Nb0lFRfLfzKyM/RZTAV88IzQYe65HFUUShaP+kX8cVkrnSLHnLV23/iPd/hWWl8l4
         NSMw==
X-Forwarded-Encrypted: i=1; AL+hErGVzBalJrpC4ld28rXag/lwThu7M/u11vD2TxPntS/hvNmC/j/C3CRQzSu8QkcQsXmRnIgNy6xWHYy/@vger.kernel.org
X-Gm-Message-State: AB4q+uEGx0qrYcI6G9wcjlkuzwhtlEpl8f2AcQGkADCJVcI22naQ1Vlk
	/37cxF1O6ZNiYjSWLaZZznf54uMhxJzuCYvPArjt87B9cq4VDFX1qVUyF8WUq8rN4Pl7UA==
X-Gm-Gg: AZFdTZd+NiXNKi77GjWXF/weFtXxXPQsrwmgeY41ktSn4Lb9Ur/KSucfzkLIsA487GA
	QaAY6tAiksr1AQfbvYTYuIQWrAG/s6kOY1pTFlx4wu1NO3h8B5AEl+vdCAT6DBigd8RKMNoayD6
	bJ4q2j35fRrHwc8LczA9qHk7LExPQCxCgMtZnc0o2QqRggd4YFR2DN9UcDAn9I8eQJUYLsCv9pv
	TMlt83y0YcIIFPQLMd5Gbcb5dnSL8LIIG9cK2kCjdG7mSiVpBiSc6NGQ7ox9ku/VUKgaSFVjR4z
	Y6MxPVdRIBff9VE+JA4UX+Q5ajICoYHyKCR8Xo1IgddY063/hRHtE2SCEbKdbOs1JzqW7mRQ0aw
	meDyvBS4tlwc7BuHYQThA/+cmXXmTZqiBCpoiT3dTUgV3lloj/zMOPbQ+aze2/5aFmHRyn4z9aV
	RAqHbfFiba5BIVdyQYhKq2tKV4ivLMH4mN9Id3RLBjiMOQZt+F2xxF0TwYz4NSAdKlAzCXF6aBH
	PDxF9Kqe1AetW0ujf1IPuiu51VOEKosliPgir6cJjXgZqpwz4iQqIHtGkDfodIT6X+nlkGgnof0
	YHASOeQ5nvl0TUtLyYmVVyyZJp8BGer1uLaxsTNKVUBQW25vOwZzlP1+QzGnPJCjOPQo56a+Jy6
	DfmziHiXTciWyt4XZRA==
X-Received: by 2002:a17:90b:2e8d:b0:3bb:7853:57e2 with SMTP id 98e67ed59e1d1-3bbbb443eeamr11389812a91.11.1798514073053;
        Mon, 28 Dec 2026 19:14:33 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm27532969a91.2.2026.12.28.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:14:32 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: Ram Vegesna <ram.vegesna@broadcom.com>,
	Daniel Wagner <dwagner@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Mike Christie <michael.christie@oracle.com>,
	"James E. J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] scsi: elx: efct: fix target session lifetime against node teardown
In-Reply-To: <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
References: <20261021142818.2782104-1-yhlee@isslab.korea.ac.kr> <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
Date: Tue, 29 Dec 2026 00:14:28 -0300
Message-ID: <179851406810.2919601.6668913633172254338.efct@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Thu, Oct 22, 2026, Yehyeong Lee wrote:
> The node use after free it describes is real, [...]

I can confirm it on hardware: LPe31004 target, lpfc initiator (LPe16002B),
point-to-point, kernel 7.3.7-1-pve. efct has other local fixes applied, but
the session setup and removal functions match 7.4-rc6.

I had to inject a delay to hit it. A small kprobe module queues a 4 s
msleep() on the ordered lio_wq ahead of each setup work item, and the
initiator drops its link in the meantime:

  74692.242  setup work queued
  74692.918  link down, "tgt_node is NULL"
  74692.933  node freed
  74696.249  setup work runs on the freed node

  BUG: kernel NULL pointer dereference, address: 0000000000000060
  Workqueue: efct_lio_worker efct_lio_setup_session [efct]
  RIP: 0010:efct_lio_setup_session+0x57/0x290 [efct]

That is the read through node->nport, which efc_node_free() had cleared.
The target then needed a reboot.

Without the delay, 8 link bounces did not trigger it. The session was
registered 39 to 164 us after the work was queued.

> I have a KUnit harness that reproduces the use after free, the session
> leak and the stale lookup entry, and I am happy to write patches or test
> whatever shape you prefer.

If you pick this up again, I can test patches with this reproducer. Could
you also share the KUnit harness?

Ram, do you have a preference on the libefc side, where Yehyeong suggests
exactly one scsi_del_node() before efc_node_free() for each node for which
scsi_new_node() succeeded?

I can post the kprobe module if it is useful.

Thanks,
Ciro
