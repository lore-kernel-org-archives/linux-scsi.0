Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993012;
	b=XNhM8Ck3M5GvWp0bobUL2YI64yGKMDVIX921iyUlXmpcNW6s7aTI+/05utgtg2jG9alk
	 HBfUjVWrcfheyLo7tt7jEN8wbFCVSdU7hSAkHxE9treJTUf/lsrZoBMZ/NKsz1UNVdFP/
	 Qpv1sReEX8Elvtukwcq/4zcURr+Igvgi+oQtEyqLBum+1wV+uXyj6XBAgjtaPoZXCXK3s
	 eKOtZRZMJAiMtdhSp1I/Ulf0YAVTzqkSLnWXvhpzHBVOrTZYJ3TqEOkhisrgGSZSm+85o
	 RDMqc+1d6D4yqe2hVuI6vk0IBfo309luB9fJzhoa4aaoWlgOzBuHZ9GFeywlwfcv2Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
	b=nOEDWhg0b3XJaeB8xvDkWI/nzW1Fx31bSgJ1QnBWY8MRXACawq1ldnm1PeeNtpmYUpym
	 A1Ibqvdk/0miZZ1vRuBj3EOsQpm8GgOmqeBvv0wz0SauBQO4KeAGXP+7EkoPUFuD6zzFF
	 zz9zcFfxezQcStC85zQyz8QQjnf82xflmg/AtWm++yhT5dH6nPnQLOtbvGEiSRkeC8h0I
	 AmRWTlVJksR/H92EZsKu9hHuxBmBZ9HU2TL1x8r63IheUqQvQ509XXmFdYE2wKXIxagRQ
	 XrvWPaC4xkFIyW3Lm3HYnafk0VhIYxDzEPp794f7MpujKX15XDE0zt8L4Zaix1RsJNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DGzOXYGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851F9606A336
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DGzOXYGc
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so19988a12.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 18:30:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797993011; cv=none;
        d=google.com; s=arc-20260327;
        b=YCBjiD9MEu8YWxZ8o+AMDLE6p3j/RQwQMNwYChWjdqWSUJXK9sDGgCFNgTMOUsG7Na
         VW1X9JGvjXd+DUdon/g8Cjlg3ZO2hg1yACqet2B/QIdUkAFk8hTmv38uU2+QciNUk7Gl
         XBhySi9k9t2k5g1cAAHKQp9b4bllkhyDjr8sCfkzITTUz1VveAt+jnp1EfGIs1BVUR6O
         3gNc2TsclEklOy+BAw63ggjeZZJCNiGFoB8aRb3mT96nMP2Gmwhmavt0drc+hllcJXWf
         peiQyOwyPzuQM6KQOvP6Xm72LdeJbAgo224PobYMu4mbcb654ual+5o+vwAsMG2Pqmap
         pjsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=UiAwRA42PA+czgtbbrzoARFvbChk+PLJBXYNwycW8k1YAVpZa+2a5/XOWwomGtCC6+
         VGsoWt4Cz9olOlzXBunykUyqUbSEI/l6lf1zvlMYbT3h7wb9vfFmMRDnHx4QZEDn1puB
         QOmk2IX2F/rHIApbuskB0EjggTin/7q+w6cTgo9Pv+0mbk5SJU0Tg6leaOs02bclGwQ+
         wsbK5DgmPUl6eagHUs3gbkHfGor3XuaKV6H1XR1+Lr4eTi9zhsYEaGn/xl4PRjhe9o9F
         sZhEqqnlwtC4BHi9MbcHFNhJBTHsiHbC6SA4Te3q3fWM6BN9hDH0CYU+zDXpsYBzNZ9G
         xOuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797993011; x=1798597811; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        b=DGzOXYGcgKpK/HIL9cwOhnxIdbkBW0H5UiS2YsbgGxMn0x1R8DdcIQbULp4QSlrrH8
         Ah6//POZfimdDJBP6uDpTtCJ/4DVrP0/rmKtkvNPQEWKdUyQl1SR5RMnL0c0xM4WSSsg
         n7k5gSqnd1FI1T3hDw7Cu17X7VhGy5jF+E95Kmx7ZlV35NPFDegpUuWH1lLJC6vbKJ3B
         3efGmuCfO10YRDfjBgcBzGXIr1AEorJALwy5rHkOpel0zPAMXORtQxdOztyWqhXod0Sd
         4Ub1Nw3gF7uQ/XNEL20X12IbEha0jmtGLlT91sB/CUODgPrl7KuMQfg72APnoOTKtvyR
         sYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993011; x=1798597811;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        b=DHeTINEw4lhDswhsgXw83tY0tPGYRqfjeNng06J3RCEWHyvqZNFp00WmxEXV2T1V7f
         /6du1KEpiEhZxwg2efVECKk2QNbJFtuHtVWSPLTUZPcQtxbUoJI7UAzGSr2/do37pWaW
         vyJ/Qf7WDjc5NT9p6GwcT1S+KnV5puqDdA+Xx22TQwujCb2NkdwZ9gi8cXjSZi0ISwA6
         CXJCWGJ5OeyfMhp1tFJh7HvnE8+T53I3OkOVfYnABGv8lFc+os3ecPwAdHKpyhrSp2Ob
         wS04KEG8dFwKlplSotWlDzbQZp2SrpI1Jl6Fl44pHFrAdg9Gy0HjryyoZWmv/0azro2j
         6fAQ==
X-Gm-Message-State: AB4q+uHmgWSmRyhLi9bYxmNLPcDNgJ/4OYw07e2StunNzhW4xOfWUESo
	+1FSOpwGNP/kyj69KKzR/nyIk2JFJo5GIMuEZV3U1UfiRcFXNeSmGPG9H2X2tjm+0B5qlNHUUX4
	jgh6Nnt5mQ2P8h3F9c9IMPQJh4kGr8mK8P5JFLf36ucX1MkVRANNxHltytkE=
X-Gm-Gg: AZFdTZeIaKGZcyQew4aar2rK7Lz9A2JbHcg1VUz+UCrDyJ+eAREwcLQqFP01FYCDyM8
	ArdND1GmxPSjp7IFjUdR9LI2WH02rTwADK+xxlC2JaY9FUTfDcg7o3PJQ1cZ+GnbGNXd9o1QIQS
	2Hp57GpISEfUSpjSSLf7We4661NQ2xyE0gKKQIOX34+7GBK4UJY/U3uKUfbxpY6o8plU75xD0fu
	KTNMqfMgdl1JQa9TOd5fr2fkn7uXHMAwZCiJ/dn33cgqh9ga26B73ypRW3/VwJEmYDi8pDZcs2p
	p+HMAVqP6m853K94OW3OMKO7Pf5Q0DAEYl6RVw8dVLL1fkQbu3p/bhRFJkH2z5OXv0GP7xb7WtP
	6ii8Lk0kUHtJnNqOFhw3vBNEj/XL7BGBtfUDN0cJHBiofVJuIN09dG0dwWt8=
X-Received: by 2002:a05:6402:190d:b0:6c1:ea17:60f1 with SMTP id
 4fb4d7f45d1cf-6d2b4b19cc8mr122625a12.17.1797993010539; Tue, 22 Dec 2026
 18:30:10 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-8-powenkao@google.com>
 <sashiko-outbox-284269@kernel.org>
In-Reply-To: <sashiko-outbox-284269@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 10:29:56 +0800
X-Gm-Features: Aa3M54rVVoyjHJtxkRYca_28pb57XHQAHQqxml254UfL_FPB2FcFPR7oiVjJ-ac
Message-ID: <CA+=0d2ZzZT3o7Y0HUH9_rBC=RTQCJcjdCsRD1yLq3n44XX_2jw@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] scsi: ufs: core: Disable W-LUN runtime PM during
 error handling
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:35:37 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can disabling runtime PM on hba->ufs_device_wlun allow consumer SCSI LUNs
> to transition to RPM_ACTIVE while the W-LUN supplier is still
> RPM_SUSPENDED?

Keeping as is. On non-fatal EH, wlun_dev is already RPM_ACTIVE so
rpm_resume() returns 1. During fatal EH, consumer I/O stays blocked by
host state and tagset quiesce until Patch 8 activates wlun_dev before
unquiescing. If recovery fails, the host stays in UFSHCD_STATE_ERROR
and all I/O fails with DID_ERROR.

> [Severity: Medium]
> Does disabling W-LUN runtime PM also cause a racing system suspend to skip
> __ufshcd_wl_suspend()?

Keeping as is. On recovery success, Patch 8 activates wlun_dev before
releasing host_sem so ufshcd_wl_system_suspend() runs normally. The
remaining window only applies when fatal EH fails and leaves the host
dead in UFSHCD_STATE_ERROR.
