Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463946;
	b=YBSTkR8K3QM21ntNMx9Cgk7m+K1lq1Nvb59Ppdn6yXt8S/wLNiTQ++3yHuYkcVXN3QNo
	 gQ6ereww8C2JxHWhJnZm2BkuL4s+iPQtyQ+VMAHHS2EKI+r7iXWHL32ujJiAalmZfX/TZ
	 bbYo3Ob8+0hRdUQjaxJQDg42ft5StTrRSPoI0wk9ncWtkaPZGkm0xsCuhPUG5JEIu026j
	 Dx4X4URb1f15rCotW3hPhdL2gHDqbyYo03NpY/Y5L2MxzXBuHnRDljB71wnWi7fqnIbUG
	 s6U/IyViTcvxetNzHg+x8OFKYrdYP8zmLB2FevTaS9/NSYAnT1QV8tJY+/0uN0IzazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HtOaP2xlwthiQhcE8PnNHBv+qCwvdOmlCHW4YblgFYU=;
	b=asnsNSid/S/IFWOe0frSOu3AmWIIjMLp/JNxesJljrn8n1cqyKpMmUIP29F+fPCpcTHt
	 mHoVb2hmNz1AhOYuUU6DgwwzPv5br2BqUMLE9Np9U6MCnuAtiBgv5b5bDVyictejVlRiP
	 QAipjUm6x/DURGcuYECs4aCBX3qLWd4e8gtFtb7U5dFc8nwvOxAKHVgOolVz6UCEutF6n
	 9X911Z5z+YPAdA76+vJknIuF/84ql4qj2h5eQVDnFMlREnj7yKGMQF1Hs9RAmbViNCU5H
	 oTxhHFyZetUrpyTObCOJ0Hl+28d7pmPnOfwyFbsgYeROme7NlY0RwFV3ISaWHx/w+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHSj5mTT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB73606A31F;
	Mon, 28 Dec 2026 13:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHSj5mTT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820281F000D9;
	Mon, 28 Dec 2026 13:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463945;
	bh=HtOaP2xlwthiQhcE8PnNHBv+qCwvdOmlCHW4YblgFYU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UHSj5mTTIlqoq6vBtuKisZcuh32FCNXZ2MZIbjvBSaFZFMqHpEBax7xmJEILDYsGo
	 SxySeE9SZX6xQNJZCGPwBx7neLsXs4jyLhmbzOPZfc1uzkY+MIfUGnDpvhZF/2qu4Q
	 ONBBK9J0eXAMmxMBkbx4sKEpAOynJLgPjnim3zW+sH6OGVLnnIhcmKDx89xHq1I9/O
	 ODojMcdt67rDaTtp4wLEhhXg4Vpy0DvPtNNGEn2GPAdbx+y/QqmxuW4gvzCePdEjqI
	 mhSgscMUY83ZVzZRSQUvgLP6/2G71NYFDJSoKNG8ObK3yQatZFz7iS85X4sGNFUHMD
	 raqY/dagVK9Lg==
Message-ID: <sashiko-outbox-290456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: core: report unit attention in non-clear
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261228210945920wcnXS_d-BUw357PA33c9l@zte.com.cn>
References: <20261228210945920wcnXS_d-BUw357PA33c9l@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 13:19:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: target: Fixes trailer cites wrong commit c66ac9db8d4a
--

commit 366295175bbf3151d4362df4e59796a881a29625
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

> scsi: target: core: report unit attention in non-clear mode
>
> core_scsi3_ua_for_check_condition() uses the head flag to indicate that
> it reported a unit attention.  When emulate_ua_intlck_ctrl is not
> TARGET_UA_INTLCK_CTRL_CLEAR, it records the highest priority unit
> attention and leaves it on the list, as SPC requires, but breaks out of
> the loop without clearing head.  The function therefore returns false
> and translate_sense_reason() completes the command with SAM_STAT_BUSY
> instead of a CHECK CONDITION carrying the unit attention.
>
> A Linux initiator requeues commands completed with BUSY, so a retry hits
> the same uncleared unit attention and gets BUSY again.  The condition is
> not reported as CHECK CONDITION, and commands that hit it keep failing
> until another path clears the unit attention.
>
> Clear head in the branch that reports the unit attention without
> clearing it.
>
> Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

[Severity: Low]
Should the Fixes tag point to 325c1e8b248e ("scsi: target: Fix handling of
removed LUNs") instead of c66ac9db8d4a ("[SCSI] target: Add LIO target core
v4.0.0-rc6")?

In the initial import, core_scsi3_ua_for_check_condition() returned void and
never checked head after the loop.  The bug started when it was changed to
return head =3D=3D 0 and translate_sense_reason() began returning busy stat=
us on
false without clearing head in the non-clear branch:

  Fixes: 325c1e8b248e ("scsi: target: Fix handling of removed LUNs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228210945920wc=
nXS_d-BUw357PA33c9l@zte.com.cn?part=3D1
