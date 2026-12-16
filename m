Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436956;
	b=l7lMQ20ABPwbY35PsNO7csPRom8bobqRU/jPMSv0NtQKrUt2Unz5LoCpz01cjMuC8tb9
	 JZ3WYwlq73S/bbOcblBJSeFEVkvXiHEk7f8G9TRqGUYs9RKljdL0ViRHjkrAyRP4WH3WH
	 Pf8W6hZSUt3BxoJ7c5TB6OGMWqfJzyOqzvvnqvfYMuwSAS7bWqgllHm7VNqjp+E+gbsiA
	 9NBx1dImyufoTSvR3ARYipQYdR2UH/qTl2SPNWPtpLfY+yOCINuYjcwvbuid14z7M1zZX
	 +YzBcZ36ExXnPQRoGJpx3AhGO91dI8t2Sg51Uh3A/2pzDR4nkixa9T7+v7A8KMsYUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tu0FfgK1IMGsc0cIDvhHlCFsjTWadCTUFGOZVPXO4D4=;
	b=YB1JwpxHH3wcWZIiBlnNhujG/aHlDcunFaDiEjzMYdVprsB4sqdR0GffTuhka0aMLNn2
	 S6+zT9R3dfgEjMsNqq02JIM0HAZidECz1P9XwZWlBfFYmDE1alZGflMo8HmmdtcChMxr9
	 6bWkvPgSl1X1PUalzCW0uJJa2/87JHK2SmWOICxU7eZA2ORCpxdjUTBPKhi3e/2+VfTTf
	 9QEcDW2/xK4Zuqj7e7l3+9C3kBMX6/pZS1AgDrs+WpbjIT5ZECcLlaaC/nsJUWiwx9keE
	 ibGYdo637KHsGQ2k6A8qjAJtVn9Gak3SSeDPCjHxHuA3HZ3V9ue/7/FbukIbh1muOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdnnU3i8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0791D606A320;
	Wed, 16 Dec 2026 16:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdnnU3i8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC4B1F01562;
	Wed, 16 Dec 2026 16:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436955;
	bh=tu0FfgK1IMGsc0cIDvhHlCFsjTWadCTUFGOZVPXO4D4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bdnnU3i8o4Eg9FezEEzYsjzLvzXUXb2JGWzPgNVbqluY3pLqUmBUEylyT9HkeOclI
	 873Zm61WEGacr2zLSXHM7tyyP/AjysJvJPvDfourR0prLmKJjMK4SxIYc8EQAQu19r
	 +Eb1p4qpySUzeiwBxud+a6aurkvWI/dRt1XE+fudsH72ptqCslFRzlX4qFMMqWtQ4G
	 /SeYDROrUU4Dq83MM2ziv7nQSGgKH2cSjzyPMRPn74uSNT8KLwagcYvxDT5E5FDKfa
	 UJVnJwsbYFhUI2OQiEF3Sj42mICEenFjf5Tg1NcsAm1U87COyNXuvJ96LhyDALgkQ4
	 z4G1trs0RgfHw==
Message-ID: <sashiko-outbox-273399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] scsi: target: core: Don't abort XCOPY pass-through
 commands on LUN reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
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
Date: Wed, 16 Dec 2026 16:02:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: target: skipping xcopy_pt_tpg breaks remote LUN reset
  quiescence
- [Medium] scsi: target: omitting xcopy_pt_tpg from tmr_notify() hangs
  LUN reset on TCMU
--

commit 34c981f0711476f2dc05fad9ea31e0666a7cf73a
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: core: Don't abort XCOPY pass-through commands on LUN reset

This commit skips XCOPY pass-through commands in core_tmr_drain_state_list()
so LUN reset and preempt-and-abort do not take a reference on
stack-allocated xcopy_pt_cmd structures.

> diff --git a/drivers/target/target_core_tmr.c b/drivers/target/target_cor=
e_tmr.c
> index a23ff6f249748..374628fb9724e 100644
> --- a/drivers/target/target_core_tmr.c
> +++ b/drivers/target/target_core_tmr.c
> @@ -321,6 +321,15 @@ static void core_tmr_drain_state_list(
>  			if (WARN_ON_ONCE(!sess))
>  				continue;
> =20
> +			/*
> +			 * The READ and WRITE commands issued by EXTENDED COPY
> +			 * live on the stack of the XCOPY worker, which returns
> +			 * as soon as they complete. Do not take a reference
> +			 * on them here.
> +			 */
> +			if (sess->se_tpg =3D=3D &xcopy_pt_tpg)
> +				continue;
> +
>  			spin_lock(&sess->sess_cmd_lock);
>  			rc =3D __target_check_io_state(cmd, tmr_sess, tas);
>  			spin_unlock(&sess->sess_cmd_lock);

[Severity: High]
Does skipping xcopy_pt_tpg here break LUN reset quiescence on the remote
device of an XCOPY?

When an XCOPY submitted to LUN A targets LUN B, ec_cmd sits only on LUN A's
state_list while its pass-through commands sit on LUN B's.  A LUN reset on
LUN B now skips them, clears SPC-2 reservations in core_tmr_lun_reset(), and
reports TMR_FUNCTION_COMPLETE while XCOPY writes are still running on LUN B.

Subsequent chunks in target_xcopy_do_work() also keep writing to LUN B
because xcopy_pt_nacl has no se_dev_entry, so target_scsi3_ua_check()
ignores the reset unit attention, risking post-fencing data corruption.

Preempt-and-abort has the same gap for pass-through reads allowed under
Write Exclusive reservations, even though target_scsi3_pr_reservation_check=
()
stamps the holder's reservation key onto them.

Heap-allocating struct xcopy_pt_cmd (freed in xcopy_pt_release_cmd() on the
last reference) and adding xcopy_pt_tfo.aborted_task would avoid the stack
use-after-free and deadlock without breaking reset draining.

[Severity: Medium]
Can omitting xcopy_pt_tpg from drain_task_list hang LUN reset on TCMU
backstores?

On a TCMU device receiving an XCOPY, ec_cmd->priv is NULL while the backend
I/O is the pass-through xpt_cmd that target_xcopy_issue_pt_cmd() waits on.
Because xpt_cmd is skipped, tcmu_tmr_notify() skips ec_cmd and never
dequeues xpt_cmd from qfull_queue or notifies userspace about it.

core_tmr_drain_state_list() then blocks in target_put_cmd_and_wait(ec_cmd)
while core_tmr_lun_reset() holds dev->lun_reset_mutex.  If xpt_cmd is
stalled with cmd_time_out set to 0, the reset hangs indefinitely and blocks
all subsequent LUN resets and preempt-and-aborts on that device.

Even when xpt_cmd does finish, target_xcopy_do_work() never checks
CMD_T_ABORTED on ec_cmd between chunks, keeping dev->lun_reset_mutex held
for the entire remaining copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155009.9358=
2-1-sujaltuladhar1231@gmail.com?part=3D1
