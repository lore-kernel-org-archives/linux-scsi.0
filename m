Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742500;
	b=nqn9yoWjyxsh2fk0lPl6AEZ1sNzq3oLK2QSSqu6+hbixU65R0vXRBRT+pf2tdtR4Aarx
	 24BEEJCYE8sYXan2j53E3jPEgJ57yhBQdex3CM+ImtDNiooWR935pm4d0453cbPaHDAcu
	 973EMf8XuR+d3QoYgccDeze8URxTohOa77XSnLc3TW8fTHzF1gDp1HHg5CRfw3R4VO8UI
	 dJPKTBtji+FeDlPeq2so2DnpNYmTd7UtcnKc8UKloIoyAXmEcY7l9u/XHrfekYXQV/hqK
	 /FKVIKpvEj+Zrn3nz9pqGyT2+5olhMFoPHwXmLa+qiugqyEA1zd0HUP76IAf8gWTA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
	b=03ea8AilGu2fIJvutYL9+jNF+0Xds5vTvDVluF+MfqeKk7jqOs4h7YO5TP1gUoFiw8lB
	 DnLek2ZM+mx+vBuc/XdwuMuyKpjIInhwUSohV0OXk1uF/AIoat+VAnySIW6STPabno/yM
	 SW3+6jyNyVfondYVvIRpCKVRofDFaXc35VJekiwJDbTXUc5rPQfDdwVIMK7iERs/k0bXr
	 j3ojQxdHYqAlrhG1Ij/2PHg0OxKxWSUjQL/S7V3lXyxjUAt9+fNXdXAxERAwO3Rhjcmyk
	 h6+8dnrEQ5dhcRclSMHxfRZcZ5pYdKZUKO7bwFwU0QNnvGPb1Eob5ilHNew1t8tJrIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge0D3hxU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BA1606A32F
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 15:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge0D3hxU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso4266705e9.3
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 07:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742499; x=1797347299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
        b=ge0D3hxU86RnGfnBSIBZapnATqNOpii3xYq3gDBqWIrxpQ2a+i8qQoX7ZQDbZ6OCpf
         hzED5gNrjr0CIl8HAYI1LyEkeiJqy0dMwEwQS/JQNyOBkrIbz5zU2AHgn+Be8GtZyDph
         tLDKaK3IM1wjvKme6W4Gog5WgyXtddfQH6zOzDzrJyOp6s+P7d3q5B/akzD2/1pFcBux
         Qqr0UCa5+VplF9eF3MnVi/RV8aXy8ft/l9FCJXzkBH3iVd3Oycsm5UOdXJg4V9NMQQ1L
         o5HHkFqIZw/bvccoOM1zoUcuyTkOb9FTC/B0hqDpW4N0OrLcYM5hyg9kR+9sxb7Z0trw
         8m1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742499; x=1797347299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
        b=Dp/DSgxOI9WFF/vgV18ag4osaLb50uQYcCcDmb/zaGOBJCVHzHOa4Jly1kC+CIrMGi
         N8cvb64+7m8/sXBUuxf803tbXQ6Rw6mJ/udhgB/+FS53rr7gi03VtIowguDCTgw+2b9P
         jLtFPMqkxviba/dLV/Bv34422hUJIcnd/gXD/jvL1j78zVIdT7VJtUKVUdGJ8K1T6CLi
         NgY8JRvKFx10M87THshSfNJghzPcRaxJuMTb2E4wl5N/wdAa3RrfIGryikeah2EybHWr
         cciAynR8KnTY7XIJnTbDC+PS+OmMEOEVdILOWkpFPoJ5xFXh8QFj6YOpGGWZ6jstYFrt
         CWdA==
X-Gm-Message-State: APuU4Z+hun9dqKrnSzwB2bNBZIyyq4IqqfFIjAvX/PUqApq1eO4YMeR2
	lZ7MeOc7ebPk8xf4dQcbWMvsgNz+n+vjPJIgdx09O8PmKAHDGxjpzw9R
X-Gm-Gg: AZFdTZcTop1Aa+kcpFZBmmRzZU/lEd2yP9DRgA3zpveMITHc+GY1oBp4anXV4yC1wmZ
	XeAjQxJ+PqJW24Pyrbw01DKJDHBOnub5/434AmLJcp6ml2+RLxl6ql3JOnXs6Ay4Vycyi3vfPFQ
	cmb7xFB5LSPQ4qjP8g/KLnKtPabVxyf4QeLK1fmyzkaKikI2SVT6/NT+4LqrPgvssOSCzByvs6C
	dPyZC2+6Am/KPNZstAH4jzdUKmPsM1sMdWgaiJjnz/XhT71jC3kj84B1E9p1pNAmgPExwRuFSRz
	hKE8Jo8+BQ3F9tvtg5qRYbNZ9w2BRbt7uMXCyBzeN+un24yfL0Yv8mq97/zn1yMXzFR69TE+aPl
	cHcfxrgl/CXQ4kEn252REse4MZBkF2tZPEw8kI0DGctQnnEqUnqjlNH0K01GVBzKjznUGtLZgRe
	+UuqwJcAZXJIuo4ZRiPAVXSo3E6AEF2TVlfdTX3pqGX9bWq+Nz8fr0F6gfhcYPg9DSyW4IvE2Xj
	Imquwldw+WABYkU2l5tgaH5HjxUtLyW8jw9f2ZFk2owNCi4y3u5Lxx0kwlIdqeLThJY+zPundLe
	SMW3FUCMKG7AVyfJ6eZ5Eicqz8rICR5OyBPn2Odh
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr293782955e9.5.1796742497678;
        Tue, 08 Dec 2026 07:08:17 -0800 (PST)
Received: from localhost.localdomain ([91.223.207.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm49466875e9.3.2026.12.08.07.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:08:17 -0800 (PST)
From: Benjamin Saiz <benj.saiz@gmail.com>
To: ziyuzhang201@gmail.com
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mkp@kernel.org,
	James.Bottomley@HansenPartnership.com,
	aacraid@microsemi.com,
	baijiaju1990@gmail.com,
	Sagar.Biradar@microchip.com,
	bvanassche@acm.org,
	thenzl@redhat.com
Subject: Re: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a pending ioctl
Date: Tue,  8 Dec 2026 15:08:06 +0000
Message-Id: <20261208150806.3485-1-benj.saiz@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130092742.61003-1-ziyuzhang201@gmail.com>
References: <20261130092742.61003-1-ziyuzhang201@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ziyu,

Your RFC leaves out "a rule for when an aborted FIB returns to the
pool". I raised the same question from another path two weeks ago,
and it is still open [1].

In my case a signal interrupts a management ioctl: aac_fib_send()
marks the FIB as aborted (done = 2), and on SRC controllers
aac_intr_normal() completes it on the late reply but never frees it,
so the 8 management FIBs leak one by one (reproduced on an Adaptec
6805). The reset flush in your scenario reaches the same state: it
calls complete() without setting done = 1, so the woken waiter marks
the FIB as aborted too and returns -ERESTARTSYS. aac_fib_setup() then
rebuilds the free list from all FIBs, so the FIB is not lost there,
but who owns it during the reset is just as unclear.

In [1] I proposed two directions: (a) a scoped handover for
ioctl_send_fib() on its plain path, freed once by aac_intr_normal()
under event_lock; or (b) a series that first fixes each caller, then
frees every aborted FIB on completion. A completion the waiter can
tell apart from a firmware response, as you suggest, would belong
in (b).

Adding Sagar, Bart and Tomas from the earlier thread.

Martin, James: both fixes depend on this rule. Which direction would
you accept?

[1] https://lore.kernel.org/all/20261124124758.3485-1-benj.saiz@gmail.com/

Benjamin
