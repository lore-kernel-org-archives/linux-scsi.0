Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492019;
	b=WHgpa62Dm6hQTADV1IDN33pIQSs0Pu7idPE7liLMw3RhiDjHluwzKnFdnjMapZfJvjZh
	 sFW8qd6wUbCayHcKcq2pLHWA74Uqk3rR5TNGRyIpxcuqs/uE5pzbKN+269xr95p8Iodfj
	 46YARM8tzJqO59TNJmpj7craEGWhYG2j1LOaam5BSBYAqE0DbM8MViAqcFs589iCBYm0j
	 pxxVDqF3R3sfqcTRAOr6mBImnH67pNVylsVPGkzJz9nHoBEQVM82ftqmqz8ZfuQNxHQY7
	 cb59iK8IPMwdHedzb56W0PPG3i25xmkmmVkMBfp89yhWI0gAoXyWSnJo/V2lUeCv6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SZwV4TiG5Da8RWAFLFWJNAOBfoYV84NZGX3NLlzZX70=;
	b=Kgi6uTLCzoXlwDfNgyH+MErC2O9OEnv8wtS4oRI52Syy0qNjqgjpTMO8whz2hB7muyge
	 SdMtmQ3LN3vqou0sh4P8BsuAJLIywpDuwp6uniVOZn0E5TwaCj7vIRV6LBbRJqWN1a5nt
	 QUKQLZg8ZiYU2lojgsiJEgsSRyKjTaF4OayUNOgpe6K6ypG2TFHtcRqwp8wbcpzFMV+hp
	 BgnWFaXyn6nV6QYRhm6cBdY25W0ZUmCpztY/CLLdht6BQqt7zpdVE+uyiB6qlisIgUMB3
	 IYlNgQwPC8YY9usVsWj3EGOOA9ClwtJJI9MXJgoCTGsN8F9/iIN+xr6kj0z2RMEKohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF83bzyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F5606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 21:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF83bzyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161581F000D9;
	Mon, 28 Dec 2026 21:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492019;
	bh=SZwV4TiG5Da8RWAFLFWJNAOBfoYV84NZGX3NLlzZX70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IF83bzyqxtxTYWuMf8bLXlC9WZ2RQFIYh7AHwG6ouDRVOMz86ntOjQC70HWa8i8cF
	 sYhbnEDh5Nt51E/hM9MGGSnQtw4Wl2srK1BVlJBYu8nSZzseuDC7ZujoyxTfsSq9fj
	 Q9/E8jxKs0dCSHAFpbV+ysWBTg3Uhtf5e5oPjnLQmqq6yTr9ZdQmFeSZlJhuCtroJ1
	 TpgjgWyJ+smsJhbZEnkgUMIRUhXmy41VOc3eburhTzHHdf/LW7p2x8P+9k97h1DelB
	 j7oN5qz2oxPtVUxQyWDSl7aNtT2FN9gUWtxOXYCspObkkhfWFTdxzL3/6ynea2cJx0
	 cKP7rWYb26GWg==
Message-ID: <sashiko-outbox-290876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: fnic: Avoid waiting for the FDMI timer under
 fnic_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261228205218.69602-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205218.69602-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Mon, 28 Dec 2026 21:06:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: fnic: fdls_process_fdmi_abts_rsp() breaks
  timer_pending() guard
--

commit 9c763226fe307466c3fdbc091be6bdcfdedd2478
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

scsi: fnic: Avoid waiting for the FDMI timer under fnic_lock

This commit replaces timer_delete_sync() with timer_delete() at the
fnic_lock-protected FDMI call sites, adds a timer_pending() check to
fdls_fdmi_timer_callback(), moves fdmi_timer initialization to
fnic_fdls_disc_init(), and deletes the timer unconditionally in
fnic_remove().

> diff --git a/drivers/scsi/fnic/fdls_disc.c b/drivers/scsi/fnic/fdls_disc.c
> index b04bb9a5dfa85..c11518469e612 100644
> --- a/drivers/scsi/fnic/fdls_disc.c
> +++ b/drivers/scsi/fnic/fdls_disc.c
> @@ -2450,8 +2450,8 @@ void fdls_fdmi_timer_callback(struct timer_list *t)
>  	FNIC_FCS_DBG(KERN_INFO, fnic,
>  		"iport->fabric.fdmi_pending: 0x%x\n", iport->fabric.fdmi_pending);
> =20
> -	if (!iport->fabric.fdmi_pending) {
> -		/* timer expired after fdmi responses received. */
> +	if (!iport->fabric.fdmi_pending || timer_pending(t)) {
> +		/* timer expired after fdmi responses received or rearmed. */
>  		spin_unlock_irqrestore(&fnic->fnic_lock, flags);
>  		return;
>  	}

[ ... ]

> @@ -4029,7 +4027,7 @@ static void fdls_process_fdmi_abts_rsp(struct fnic_=
iport_s *iport,
>  	 * Otherwise, let the timer pop and take the appropriate action.
>  	 */
>  	if (!(iport->fabric.fdmi_pending & FDLS_FDMI_ABORT_PENDING)) {
> -		timer_delete_sync(&iport->fabric.fdmi_timer);
> +		timer_delete(&iport->fabric.fdmi_timer);
>  		if (!iport->fabric.fdmi_pending)
>  			fdls_fdmi_retry_plogi(iport);
>  	}

[Severity: Medium]
Can calling timer_delete() here while other fdmi_pending bits remain set
defeat the new timer_pending(t) guard in fdls_fdmi_timer_callback()?

Because the condition only checks !(fdmi_pending & FDLS_FDMI_ABORT_PENDING),
an unexpected BLS ABTS response (with FNIC_FRAME_TYPE_FDMI_PLOGI) arriving
right after PLOGI ELS_LS_ACC deletes the newly armed RHBA/RPA timer while
fdmi_pending is still non-zero:

CPU0                                CPU1
                                    spin_lock_irqsave(&fnic_lock)
fdls_fdmi_timer_callback()
  spin_lock_irqsave(&fnic_lock)
  (spins on fnic_lock)
                                    fdls_process_fdmi_plogi_rsp()
                                      fdls_fdmi_register_hba() / _pa()
                                      mod_timer(&fdmi_timer, ...)
                                    fdls_process_fdmi_abts_rsp()
                                      timer_delete(&fdmi_timer)
                                    spin_unlock_irqrestore(&fnic_lock)
  !fdmi_pending -> false
  timer_pending(t) -> false
  fdls_send_fdmi_abts()  <-- aborts new RHBA/RPA

Once CPU1 releases fnic_lock, the stale PLOGI callback sees both
fdmi_pending !=3D 0 and timer_pending(t) =3D=3D false, bypasses the guard, =
and
immediately sends ABTS for the newly issued RHBA/RPA registrations.  Even
without a racing callback, the active registrations are left without a
timeout timer.

Should timer_delete() only be called when !iport->fabric.fdmi_pending?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205218.6960=
2-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
