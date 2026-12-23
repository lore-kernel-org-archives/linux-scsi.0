Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011281;
	b=C3TAGBZfZls+Pt1ZyEkSQxovAIlkeI+hHwekZAGShd/W0lwuK0GcTy1fBFUeQmvUB1FI
	 Hn0LnEhIlPgJPl7U2rEYLE64BVSaCreN/qhh5h/pzTLQk13m+GJ+kYtSB0pGDAp/tcHGR
	 DN0qCAad3M/IXH6tascQeOKn0+pf/kLvgzLEGXleUnVbw2tj0lsiXQb52yNpds6szbJ39
	 kc94dILzZ3s8nuLMZNOIXSc9IgWgattmqPpXseAy3sLN/rdwjakxVT7/VJLvFG9BC29Xk
	 EpwRzV6FWaqUiwJ7YVT2TxqA9aPgnNHkSoa/2bJOI3SWhX3RJtqC22OU19xo1UzIUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ioHE62xfyav+pjnzs1LlSXtpuFxR+udf+SgbNGnvSIg=;
	b=GHJedw+QuqvG8t7fYT+3SYA9OLqQSf3T5/L2/7ZfRL5yBhlC/wEjXn5YsIkbjU2z+ryL
	 1bPKDDEG9ZCPcVBeLW9RTh9IG/nBqOT0MMMpLB3nnWiz7o39oIf3+iKyKIkvdbm/10Qh0
	 T9MoJY7ne6YolP9ICtsrljj+Q9D5gX5+6rP4YIcsey7W98OpMdq+CfpUBYIVjB3sZ8ys7
	 5aaJpXyakZlFqjK7U9IzsBs677LuUMkQPmStDp2mkAkK2sc9Es5z6/scCCotWuUxdHIaE
	 GVGG/fRuAlH+y/WjN4y33ZfNjX7VVrX+LqOG9MoqWwqkfGeR6wUSdBmiizL3ch7UhhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG0cg6DH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC62606A33B
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 07:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC62606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG0cg6DH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1938165eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011280; x=1798616080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ioHE62xfyav+pjnzs1LlSXtpuFxR+udf+SgbNGnvSIg=;
        b=yG0cg6DHJQSv2EQ5ZWdglfpWKZFObC2GQhHU3JrfVaHiSKbEFVhfOjF6Yc1EW24Flg
         DTtz+0WQfnZZB+SWXwBrcWoy/DjMaCP/gf7hWfgmrEbGJ9OpnUNufSabFdorT1Izm/hK
         VOpprdlvkC4MF68F5hzjRT53CJefWPMj/pHD01DUDamIeBVRa/ALKmYcJnavd5/cPgD5
         KOKZhaf80dnDNdD6DEMyjfc0OWIQzSkzqSxEjk2vKHCowVWd+lQKvPr8NtXwSXpz0Zoz
         SPh0zuVL401cSkds2dz6RupBIyTMl13ARQQfqJK58ZxEwqiAUg3VlwUEZBxc/IGNwliI
         PDrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011280; x=1798616080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioHE62xfyav+pjnzs1LlSXtpuFxR+udf+SgbNGnvSIg=;
        b=QAT9MuvJWtYxUy9NXOJHGIPrKyFyyOokzpTP3zvgkEXwn5YCzq/5Wto9qgaboIC2W8
         HnTzdE7rFI6fPtWZQ96vOMBb1OlvjsVOtr8Lv4hW21Z4aeHFuL6bol4czMMp1Vw0yH8Q
         20Tod02fzpXP0uGDAQ5WMpkD3Tq7F2YZqHvDknEiriIaoLTUwnw9R2eVENfKnqoN9CUE
         +iJV/p+p9dxrtAK80SM8KhXwURtG2OH5fmlW6zqdMsAwGY/LLNe/tq4nVG6nHxAgijpF
         7mFBbVM5B2JLS8fqFc0DI0fJRtEpng3LgHxxkcwMk2w5FH15L4jDHxAdYihF4Yal12qP
         voJg==
X-Forwarded-Encrypted: i=1; AL+hErH6T4A4xZhQRhJOLQX0yVlEY39g/2ROf3Y0Qf3mJfcB0vc2mlreaZ1ggGx48UklP9msi+Ckhba+hgKc@vger.kernel.org
X-Gm-Message-State: AB4q+uHW6lxNVEOWZFL6ghdtsn0jUErwQG6YruFbvel1PwQU1NceqI3T
	VW3YHdtu5JYCwjlZgnUnJwkBESBd0COikKCZXEG0Ck0lHiM46LU0l9hx
X-Gm-Gg: AZFdTZcJrmAhcF4OQQwiORdTiNurRXXIBO/zYEWwVX67a2Xu8zE+LPUtlVubHUGY/BK
	J+EyKzCLErYUImpIqj/hWCRQpR9YS7IEiGIVSOnSYSGAsFzhUIHVPxlWWdgmTQf7MO/YM3jd1K6
	TI13OiQbqvdoth02gkHo9ama1rwaYaqccs8CQRXl692cendS4VBZaUQ0A9IT0hvLNGubEGZ+AX/
	MvrNdxMe3+hRaFJ8RzcjwYXcFOaGee0m5JZwXrw5VjxIYKNVulykDP2iC27u60giVss0sOtN5ce
	yGpXmAQ8Sjuj5oG7Ml7QRORgJznElR+FIu4YdQuZIXUbpyEjQmM0NtAqrexWh8vXHLvbHXDjGWH
	R5xEelXuP0Je/WhBETkY5cz2Doc61UpJKlabUZDCJ0RzEzSN/cGo6qO2FBlgXMgbQnfGEsGf4J8
	zNnnpIEcZLdeGepI5wVDU3gPnCYayXrTZK7gRDZGYy5vjED65FG509j0e1AsoJG4r+abWLLj+6X
	dtiV6pPlnz8om4mbik9SwKl2X1mGm82bo1ZkSuRwlKebMfysuQ60cGfr7nbEP9B0pm0Lyy/zf31
	SEfin1zj9onaCZIikG8FGE3BqbIKPnvDQup6PJ9dObmg
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr7639507eec.14.1798011280107;
        Tue, 22 Dec 2026 23:34:40 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:d170:748f:54de:f870])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm14609851eec.15.2026.12.22.23.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:39 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Bart Van Assche <bvanassche@acm.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	lsf-pc@lists.linux-foundation.org,
	linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>,
	Bean Huo <beanhuo@iokpp.de>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and SCSI boundaries
Date: Wed, 23 Dec 2026 16:34:33 +0900
Message-ID: <20261223073433.218324-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <344a25bf-ef20-423b-b9dd-4f82a8fb6228@acm.org>
References: <344a25bf-ef20-423b-b9dd-4f82a8fb6228@acm.org>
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

Bart Van Assche wrote:
> Why to reimplement the SCSI core? An important goal of the Linux kernel
> as a project is *not* to duplicate code. Is the above perhaps a proposal
> to duplicate the SCSI core into every SCSI driver? That doesn't make
> sense to me.

No. I cited ub as a warning, not as a model to follow. If we end up
reimplementing most of the SCSI core and sd in a UFS driver, I would
consider that a strong argument against taking this approach.

What I'd like to find out is how much of that work blk-mq already
does today, how much UFS actually needs from SCSI, and how much we
would have to implement again. I'm asking this about UFS, not
proposing a change to every SCSI driver.

> I think we should preserve the UFS driver user space ABI. I haven't seen
> a good reason yet in this e-mail thread why to modify that ABI.

I agree. I'm not asking to change the ABI on existing systems.
That's why I said we might have to maintain ufshcd for a very long
time, even if we decided to use a different driver on new platforms.

> My experience at JEDEC is that I haven't seen any good proposals for new
> commands in JEDEC. As an example, UFS FBO (File Based Optimization) is
> something that has been proposed in JEDEC and that is not supported by
> any other type of storage device I know of. However, I think that FBO is
> strictly inferior to ZBC (Zoned Block Commands), ZNS (Zoned Namespaces)
> and FDP (Flexible Data Placement).

FBO lets the host ask the device to optimize the layout of data
that has already been written. ZBC and ZNS constrain how the host
writes data, while FDP lets the host give placement hints at write
time. These address different parts of the problem.

I don't want to argue which is better. I agree that getting a new
interface supported across the block layer and filesystems would be
a major effort. But my question is about the driver below the existing
block interface.

> Hmm ... why would the SCSI core have to be modified if UFS evolves? If
> UFS devices only accept SCSI commands, no changes in the SCSI core
> should be needed, isn't it?

I agree that UFS has to follow the SCSI architecture model and the
semantics of the SCSI commands it adopts. However, compliance with
those standards does not mean that the Linux SCSI core can remain
unchanged as UFS evolves.

Take START STOP UNIT as an example. Nothing about the command changed.
What we needed was a way for the PM path to fail the command rather
than wait for recovery while holding a lock that recovery needed.
That required a change to the SCSI core [1].

In the other direction, ufshcd needs to send a NOP OUT during
recovery. That's a UFS management operation, not a SCSI command,
but it shares the transfer slots with SCSI I/O. The SCSI core now
provides a reserved command path [2] that ufshcd uses for this [3].

I think both changes make sense. The SCSI core already leaves a
number of decisions to low-level drivers, and making the core more
flexible can benefit other drivers too.

But what I'd like to discuss is where we draw the line.

If we keep moving policy decisions into the low-level driver or letting
it bypass common policies, how much of the benefit of sharing those
policies do we retain? Is that a good direction for SCSI itself?

I'm not claiming that a separate UFS driver is already the better
choice. But I think we should weigh the cost of keeping the two
layers in sync against the cost of implementing and maintaining a
separate driver.

> I think the above questions are the wrong questions. The question that
> should be raised is whether anyone can come up with a new block device
> interface that is interesting enough to convince filesystem developers
> to spend 10 years to implement that new interface. I think 10 years is
> about how long it took between the introduction of ZBC / ZNS and mature
> support in multiple Linux kernel filesystems.

I'd be interested in that discussion too, but I see it as a separate
topic.

Even if the block interface stays exactly as it is today, I think
it's worth discussing whether keeping UFS under the SCSI mid-layer
is still the best long-term choice for both UFS and SCSI.

[1] https://lore.kernel.org/r/20221018202958.1902564-4-bvanassche@acm.org
[2] https://patch.msgid.link/20251031204029.2883185-6-bvanassche@acm.org
[3] https://patch.msgid.link/20251031204029.2883185-29-bvanassche@acm.org

Regards,
Jaemyung
