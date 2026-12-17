Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498082;
	b=EB1R6Xthh6CXFYBOn9bmuf6BNun/14GsyXId+cqDWKqgT6Hlj4QYfCgv+biUKCl2RNSv
	 ShE+kTv7QsjaIU1ln9mCbeOf0zvqAW4+xHLatkXO5vBU39c4bx3tdszFNcnnal3ahTYGB
	 Njc0jRLy4miGDejM5JNl+O1dhARoHiwSPQ8PyAGJowOwpTyG1C0HLpWJqKvULbhkDDIch
	 V9H0EKWEriBc9cgaShZWH8pOrbJGbA7YJCYgmXQCmoVOlig4feOEl2WC6QmQpm/2rosS7
	 v409zdpYfmcL3apKwWdDi+WacpTYP2b+1Ulh2mHUakhGxS7eq+J6X9zB9snMm5uCIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vOErvbIu1IOqfy6s+KKwUEOKzcYj+3Eqz7EtbfTevP8=;
	b=EhwZhJ+sf2+G3ar1Pk1RUyQvnFfhBBF9Cvd4uo8yGe/Kt32pFanfNw2HOWytKuAeni3j
	 TLybi0sO7+l4A8+l7pKvPZ9KYX2sqHh0EJvmoZIEnciXJvvqkSJvkNHG0thwGyCAS233K
	 /fx1drcvymY6QiY9heEMarqfXwIFkeF/EJQCgiIqFxtW3jFXlgTIMambkUn4jPTR1Lyud
	 R3VfKPizCRSwKTg/1jLXK9QTspRW6MWyuDp7Xwyk1Ux0Ctxz3o/OdQEKhIwK8hgQOr1DT
	 419HIyaexURs+NZV5/YeSJ9kvSisg0gj3FcdnFsyKc1byshK6BnDEg6h/g2EYxADlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWQzhwiY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBE0606A32C
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 09:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWQzhwiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A671F01568;
	Thu, 17 Dec 2026 09:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498082;
	bh=vOErvbIu1IOqfy6s+KKwUEOKzcYj+3Eqz7EtbfTevP8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CWQzhwiYrpgG0hKzvuyCspI4lUb6p1u2fvX4eqtMMqKTFzRMQsfGhgZZpphN8B4vq
	 icLp6MPm6WwQcg05JXwo3yXwAy4uz0y75+SatXF5y/+m7RMiRTzB6RfnYHNaYuObgO
	 1kN856DEur1sHFrNuY3lobpNdt7ls2siRIkMiW6FYL1K1bl/x7MmMPHxNRmFBA1Yws
	 ahNDVxif0VnD7uxLiEyr7rZ1JwGYHLpht0wj8kc5Sdo+Gp44B0eVAprbUYxXELq9m+
	 n+uQwyb5WNp/SiF+dsghEP5pN4sDt8JEPDepPyX8EOIRJUSwvnrYo/Ev3ePeAno3r8
	 pE6rf2wydXLgA==
Message-ID: <sashiko-outbox-274846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA
 is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
References: <cover.1797408126.git.powenkao@google.com>
 <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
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
Date: Thu, 17 Dec 2026 09:01:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufshcd_mcq_compl_pending_transfer() misses disabled MCQ
  queues
--

commit d9e2c047db616729f84f67d414062fa949ecb127
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled

This commit adds an early return in ufshcd_mcq_compl_pending_transfer() to
skip polling MCQ completion queues when force_compl is false and the HBA is
disabled.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index ea5454b2eaf6d..f5c193292639b 100644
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
Can ufshcd_mcq_compl_pending_transfer() still poll disabled MCQ completion
queues when HCE is already 1?

In ufshcd_host_reset_and_restore(), ufshcd_hba_stop() clears HCE and
disables MCQ queues while hwq->cq_head_slot wraps back to its non-zero
value, then ufshcd_hba_enable() sets HCE to 1 before ufshcd_device_init()
calls ufshcd_link_startup().

If ufshcd_link_startup() fails during ufshcd_err_handler() ->
ufshcd_err_handling_prepare() -> __ufshcd_wl_resume(), ufshcd_device_init()
returns without stopping the HBA, before ufshcd_config_mcq() resets
hwq->cq_head_slot and re-enables MCQ.

ufshcd_err_handler() then calls ufshcd_complete_requests(hba, false) while
ufshcd_is_hba_active(hba) is true, so ufshcd_mcq_poll_cqe_lock() still
walks empty entries against the stale hwq->cq_head_slot, logs "Abnormal CQ
entry!", and writes REG_CQHP on disabled queues.

Should this check also verify that MCQ mode and completion queues are
enabled in hardware (e.g. MCQ_MODE_SELECT in REG_UFS_MEM_CFG or
QUEUE_EN_OFFSET in REG_CQATTR)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408126.gi=
t.powenkao@google.com?part=3D2
