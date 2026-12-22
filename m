Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942906;
	b=m1AWmnZ2WE6bcliG2t7gsteTfvMKg+20gLTebgVlzLNU9xHUqXIRqXU5SZPVaCykJdjq
	 GAz6hZGOOuBzH6C0da0MP1iQYEwSHYHyEq3kZ5X613ncln5YKlnlZLyl+rVd3pTDgs8Bv
	 icvDuBEDzMk58kYXcHMUf5iDledQ2yHV5yrV2XtEu463M4o2gSvYmz2yxPHEZHmj7FNqX
	 ivhJZjTdaEjDEJN5+ZYRXDsftIU/vSmwOKkPkGhZUWZrlt/aBi/2AhFBA8FV+msC8FEKJ
	 Akk7USUgxaRKnECjrmYl6rkYiI9T75LdMLMrpZ91cmrY9YaiUG5RmWs+WfrAvnUCaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FMemSmvgulANnOYdDACJRQizeoNQhDA3gjJxF10XZmY=;
	b=0UaWbw3druaVbVs85QuLniQVbjtuX0AJq5yKxTx9SIBbLII4pGmABQPPhC3N9rX6Tal4
	 60M/BVoEfb0PNv6Bk+7tzDks1v3GXU+5Xy8dUiEzajfJb0ktRCFOnkfBmw5saAUOqIStf
	 j0W7UoFdsR8WkqaPkoJTwVyRD9HaH6OxWmc3Ldewve6hWnSoyW/FcHMkest+fEnr6jwmA
	 5MbTeeHc6SiVExowVtcbBNCRqcQCfTNQHrwAzWL0RjPt8qHlMS10f6lyW52NoqHG0LWLE
	 ELm2HhkiaCDn0KrQo6fs/usDbmN4XzKfRbl4eE0N2U/xulfC5a8L0tUumgQ7DhT9zaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2x7lafd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC11606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2x7lafd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0CB1F000DA;
	Tue, 22 Dec 2026 12:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942905;
	bh=FMemSmvgulANnOYdDACJRQizeoNQhDA3gjJxF10XZmY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=n2x7lafdcNfSChxbqpoqcpFedJq2twMpsr62pjhfM72JdldTH+jrBfDtlFXC/Z0DF
	 yOFNy37FVcOscxyummj7JVIuRsxY4LE2fiKY8sol3o4mcHuoHbhhPzwQszCdTUHg+C
	 SqJ0rSi93BAcYuWP5eB+PhqejRNKv7l3Su1QqPP2K4uB/DCzSNiMkWX8Du03PkIAzt
	 gqxaR9zckZH6yEaneNUpLi1ljmlpoMjbO8kREsx7v0lzehPBi8fxZjdLvWBGw014d2
	 lrvfg0/i/xmsLMa1f7hnK1+i9IZCJkl8Yg8mUBNhqGXrgoyQTw03QCf83/9HmxhuD9
	 TmEM0CvY3rwtg==
Message-ID: <sashiko-outbox-284266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] scsi: ufs: core: Skip MCQ CQ polling in EH when
 HBA is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-3-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-3-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:35:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufshcd_mcq_compl_pending_transfer() misses disabled MCQ
  queues
--

commit e05ba65ac9f6aca67718831a60a58d42c861cb13
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled

This commit skips MCQ completion queue polling in
ufshcd_mcq_compl_pending_transfer() when force_compl is false and the
controller is disabled, unless UFSHCI_QUIRK_BROKEN_HCE is set.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 0b3f3cf5a9ab6..bc0cd8b674dde 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6159,6 +6159,11 @@ static void ufshcd_mcq_compl_pending_transfer(stru=
ct ufs_hba *hba,
>  {
>  	int i;
> =20
> +	/* Skip CQTPy polling while disabled; hardware resets CQTPy to 0. */
> +	if (!force_compl && !(hba->quirks & UFSHCI_QUIRK_BROKEN_HCE) &&
> +	    !ufshcd_is_hba_active(hba))
> +		return;

[Severity: Medium]
Is checking ufshcd_is_hba_active(hba) sufficient to prevent polling
disabled MCQ completion queues?

During error recovery, ufshcd_err_handling_prepare() can resume through
ufshcd_host_reset_and_restore(), which stops the HBA (resetting CQTPy,
MCQ_MODE_SELECT, and REG_CQATTR.QUEUE_EN to 0) and calls
ufshcd_hba_enable() to set HCE back to 1 before ufshcd_device_init().

If ufshcd_link_startup() then fails before ufshcd_config_mcq() and
ufshcd_mcq_enable(), ufshcd_host_reset_and_restore() returns with HCE
set to 1 while MCQ queues stay disabled and hwq->cq_head_slot remains
non-zero (ufshcd_mcq_compl_all_cqes_lock() wraps it back to itself).

ufshcd_err_handler() then calls ufshcd_complete_requests(hba, false),
passing this check so ufshcd_mcq_poll_cqe_lock() reads CQTPy =3D=3D 0
against the stale hwq->cq_head_slot, logs spurious "Abnormal CQ entry!"
errors, and writes REG_CQHP to disabled queues.

Checking hardware MCQ or CQ enablement (such as REG_UFS_MEM_CFG
MCQ_MODE_SELECT or REG_CQATTR QUEUE_EN), or tracking operational queue
state across reset and ufshcd_mcq_make_queues_operational(), would cover
both HCE =3D=3D 0 and this post-reset window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D2
