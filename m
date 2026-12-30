Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635276;
	b=xO7Xug3zKeMF97NlHkb78gIuPKu+r0NW1XpDc4BNkmv4HSSkgiD/y30aC51mqsddBn0U
	 HENBbMADXORb+lW9vnK8/HvAP0TuHHc0rJSYBKJHNTgqcTBx60bHmDmNe4Pw+zikp6HTH
	 o2Mt/V0/0nOo2eLFaTP3okuFf1cTTc8r61wlpuAiiTzCVrvN9Gure2a4nBA89yahZv2jQ
	 R4bdIDrnjU9krvYOfSZzuSxHp0R6rDMp7VFjewOOL2maavPtlj2uSg3robAfXcLG3mjM4
	 Fu/YhJh4hi0jnuhMkc7mav2aIa2bTSA8vzYhJMDkyLEbB6HyYYc6ufSYWTKAoF8xpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8uOvlpX6izd9XCIs87Z0bS50WIh9CRmMFV9gYvOLsyc=;
	b=kQq9bGSh/sY7VLiJEUeUu813amygfv9nFWFB8iz22HDyPK8ce4l2QW7uLfR/H+mWXVB+
	 4J37UjUXZ/HrKtJwMbcYPtge0uAM8RmBHJg4BumbF1PD0jsoTtTIjkO6hUAgNSkgh5XHC
	 4wLMXq+fdJvlEO3AuTAMwANdHQrgrkCtUKa4ZvPc/wBVuWZI3xkiD5mnDOx6EFPxFRize
	 F7VwCidRSD6ehhoDYw7Q21VCHeqrqWbt/dbUzJzv4NBHtg04vijn4gEA5IEDqczUMjAA3
	 /Dlp56hnY/SWChMohhIKAihwiMmVfBChTlDwwcX4gfQ1PjOP3HMn6N/OxZE1X3Um5gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSz29Kmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04E1606A335;
	Wed, 30 Dec 2026 12:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSz29Kmm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FE01F000D9;
	Wed, 30 Dec 2026 12:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635276;
	bh=8uOvlpX6izd9XCIs87Z0bS50WIh9CRmMFV9gYvOLsyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSz29KmmDVvqhzthxuc3j3eeZG/MR7AFzr7IhX2Z7333Nj2AQ2VQlycmmK6IKTbmF
	 Fjt2XWbcwpolUY5Rr8Vghzf1mXIx1SjGa1GBdrgG9hbbWylVAmlsWrjp+PsTVMKsn4
	 rfTx1GKAREQQe87f59KgqB3jmZgFwOeBdJUzoAjdb518tlZVwFp0LoRmWpmbDNSfQZ
	 RzXcgLKZRNjYri7DZMs6xbVKnpMI80ZBZLTCpcPI8COVWtefNyBnO+2zn9xKHW7ejk
	 20j2BElqRgY8K2uac0/IZtUbuf+d5gvEdSWS6nEB7XVcsJAEUOEl82f8kKKZxCS6jY
	 0FG9hy/Hf+g0g==
Message-ID: <sashiko-outbox-292822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] scsi: ufs: core: serialize MCQ abort and completion
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sirius Crimson" <crimson1984@foxmail.com>
Cc: linux-scsi@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-1-dd133bd72a8e@foxmail.com>
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
 <20261230-ufs-mcq-qcom-fixes-v1-1-dd133bd72a8e@foxmail.com>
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
Date: Wed, 30 Dec 2026 12:54:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] scsi: ufs: mcq: unconditional 500ms poll stalls and fails LU
  reset on SQEs
- [Medium] scsi: ufs: data race on lrbp->mcq_pending during
  ufshcd_link_recovery()
- [Medium] scsi: ufs: unnecessary hardirq disable on hwq->sq_lock in MCQ
  submission
- [Low] scsi: ufs: mcq: ufshcd_eh_timed_out() skips lrbp->mcq_pending
  ownership check
- [Low] scsi: ufs: mcq: missing Fixes trailers for pre-existing MCQ bug
  fixes
--

commit 6c1419ee81a4b035eaad585525a49e8195e7e9b4
Author: Sirius Crimson <crimson1984@foxmail.com>

> scsi: ufs: core: serialize MCQ abort and completion handling
>
> In MCQ mode, neither blk_mq_rq_state() nor SCMD_STATE_COMPLETE reliably
> distinguishes a timed-out request that is still owned by the MCQ
> completion path from one that has already finished scsi_done():
>
> - ufshcd_mcq_sq_cleanup() previously polled OCS only for device
>   management commands, even though CUS can become visible before the
>   matching CQE for SCSI commands as well.
> - ufshcd_mcq_force_compl_one() checked only SCMD_STATE_COMPLETE, which
>   scsi_timeout() can set before any CQE arrives.
> - ufshcd_mcq_sqe_search() stopped the controller SQ without holding
>   hwq->sq_lock against concurrent submissions and ignored stop/start
>   errors.
> - ufshcd_clear_lu_cmds() ignored ufshcd_clear_cmd() failures during LU
>   reset.
>
> Track active MCQ ownership explicitly and serialize recovery against
> submission and completion:
>
> - Add bool mcq_pending to struct ufshcd_lrb, set it under hwq->sq_lock
>   in ufshcd_send_command(), clear it before scsi_done() in
>   ufshcd_compl_one_cqe(), and initialize it in ufshcd_init_cmd_priv().
> - Add ufshcd_mcq_poll_pending() to reap the CQ and read mcq_pending
>   under hwq->cq_lock, and use it in ufshcd_mcq_sq_cleanup(),
>   ufshcd_mcq_abort(), and ufshcd_cmd_inflight().
> - Guard ufshcd_mcq_sqe_search() with hwq->sq_lock using
>   spin_lock_irqsave() (matching ufshcd_send_command(), which can run in
>   softirq context), return a signed status (1 found, 0 absent, negative
>   on error), and return -EOPNOTSUPP early when
>   UFSHCD_QUIRK_MCQ_BROKEN_RTC is set so broken-RTC controllers fail
>   abort cleanly without touching sq_mutex or stopping the SQ.
> - Propagate ufshcd_clear_cmd() failures from ufshcd_clear_lu_cmds() via
>   struct ufshcd_lu_reset.
> - Move lrbp->req_abort_skip initialization into __ufshcd_setup_cmd() so
>   all commands start with a clean flag.
>
> Tested on Xiaomi MIX Flip (SM8650, UFS 4.0 with 9 MCQ queues).
>
> Codex was used to assist with drafting the patch and commit message;
> the changes were reviewed and verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This fixes several pre-existing MCQ abort and error-handling bugs.  Should
it include:

  Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ ab=
ort")
  Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
  Fixes: f18fac1e2b72 ("scsi: ufs: core: Rework ufshcd_eh_device_reset_hand=
ler()")

> diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
> index 005a704624730..16ccbe3248b9b 100644
> --- a/drivers/ufs/core/ufs-mcq.c
> +++ b/drivers/ufs/core/ufs-mcq.c

[ ... ]

> @@ -630,20 +626,15 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int =
task_tag)
>  			 __func__, id,
>  			 FIELD_GET(SQ_ICU_ERR_CODE_MASK, readl(reg)));
> =20
> -	/*
> -	 * For device management commands, there is no order guaranteed between
> -	 * OCS update and CUS update, which is why we need to wait here. SCSI
> -	 * commands are excluded because the OCS in their UTRD is not updated
> -	 * from the CQE.
> -	 */
> -	if (!err && blk_mq_is_reserved_rq(rq)) {
> -		enum utp_ocs ocs;
> +	/* CUS may become visible before the corresponding CQE. */
> +	if (!err) {
> +		bool pending;
> =20
> -		err =3D read_poll_timeout(ufshcd_mcq_poll_ocs, ocs,
> -					ocs !=3D OCS_INVALID_COMMAND_STATUS, 20,
> -					MCQ_POLL_US, false, hba, hwq, lrbp);
> +		err =3D read_poll_timeout(ufshcd_mcq_poll_pending, pending,
> +					!pending, 20, MCQ_POLL_US, false,
> +					hba, hwq, lrbp);
>  		if (err)
> -			dev_err(hba->dev, "%s: OCS not updated. hwq=3D%d, tag=3D%d err=3D%d\n=
",
> +			dev_err(hba->dev, "%s: missing completion. hwq=3D%d, tag=3D%d err=3D%=
d\n",
>  				__func__, id, task_tag, err);
>  	}

[Severity: High]
Can this unconditional poll stall the shared SQ and cause LU reset to fail
on nullified or unfetched SQEs?

When ufshcd_mcq_abort() finds a timed-out command still in the SQ,
ufshcd_mcq_sqe_search() nullifies the SQE (so hardware never posts a CQE
and lrbp->mcq_pending stays true) and returns FAILED.  SCSI EH then runs
ufshcd_eh_device_reset_handler() -> ufshcd_clear_lu_cmds() ->
ufshcd_clear_cmd() -> ufshcd_mcq_sq_cleanup() on every busy request on
that LUN.

Per UFSHCI 4.0, SQ_ICU posts an aborted CQE only when SQRTSy.RTC is 0.
Because ufshcd_mcq_sq_cleanup() logs RTC without checking it, a nullified
or unfetched SQE hits the full 500 ms MCQ_POLL_US timeout while
hwq->sq_mutex is held and the shared SQ stays stopped.  Since
ufshcd_clear_lu_cmds() now propagates that -ETIMEDOUT into reset->err and
continues iterating, LU reset fails (escalating to a full host reset) and
stalls healthy LUNs on the same hwq for 500 ms per affected request.

Polling ufshcd_mcq_poll_pending() only when SQRTSy.RTC is 0 (and handling
non-zero RTC or nullified SQEs without waiting for a CQE) would avoid both
the stall and the spurious reset failure.

[ ... ]

> @@ -674,35 +665,37 @@ static void ufshcd_mcq_nullify_sqe(struct utp_trans=
fer_req_desc *utrd)
>  	mutex_lock(&hwq->sq_mutex);
> +	ret =3D ufshcd_mcq_sq_stop(hba, hwq);
> +	if (ret)
> +		goto unlock;
> =20
> -	ufshcd_mcq_sq_stop(hba, hwq);
> +	/* SQ stop only stops the controller, not concurrent submissions. */
> +	spin_lock_irqsave(&hwq->sq_lock, flags);
>  	sq_head_slot =3D ufshcd_mcq_get_sq_head_slot(hwq);
> -	if (sq_head_slot =3D=3D hwq->sq_tail_slot)
> -		goto out;
> -
>  	cmd_desc_base_addr =3D lrbp->utr_descriptor_ptr->command_desc_base_addr;
>  	addr =3D le64_to_cpu(cmd_desc_base_addr) & CQE_UCD_BA;
> =20
> @@ -711,17 +704,20 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *h=
ba,
>  		sq_head_slot++;
>  		if (sq_head_slot =3D=3D hwq->max_entries)
>  			sq_head_slot =3D 0;
>  	}
> +	spin_unlock_irqrestore(&hwq->sq_lock, flags);

[Severity: Medium]
Does hwq->sq_lock need spin_lock_irqsave() here and in
ufshcd_send_command(), or is spin_lock_bh() sufficient?

hwq->sq_lock is only taken in ufshcd_send_command() (process or
BLOCK_SOFTIRQ context) and ufshcd_mcq_sqe_search() (process context under
hwq->sq_mutex), never in hardirq context.  Upgrading ufshcd_send_command()
from spin_lock() to spin_lock_irqsave() masks hardirqs on every MCQ
submission across the UTRD memcpy() and MMIO SQ tail writel(), and masks
hardirqs across the MMIO readl() and SQ scan here.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index dfe7a25ab88e2..08cbba9aac97a 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -2446,11 +2446,12 @@ static inline void ufshcd_send_command(struct ufs=
_hba *hba,
>  		struct utp_transfer_req_desc *src =3D lrbp->utr_descriptor_ptr;
>  		struct utp_transfer_req_desc *dest;
> =20
> -		spin_lock(&hwq->sq_lock);
> +		spin_lock_irqsave(&hwq->sq_lock, flags);
>  		dest =3D hwq->sqe_base_addr + hwq->sq_tail_slot;
> +		lrbp->mcq_pending =3D true;
>  		memcpy(dest, src, utrd_size);
>  		ufshcd_inc_sq_tail(hwq);
> -		spin_unlock(&hwq->sq_lock);
> +		spin_unlock_irqrestore(&hwq->sq_lock, flags);
>  	} else {

[Severity: Medium]
Can lrbp->mcq_pending race between ufshcd_send_command() and
ufshcd_mcq_force_compl_one() when ufshcd_link_recovery() runs without
quiescing the tagset?

ufshcd_send_command() sets lrbp->mcq_pending under hwq->sq_lock, whereas
ufshcd_mcq_force_compl_one() reads and clears it under hwq->cq_lock.  When
hba->pm_op_in_progress is true, ufshcd_err_handler() bypasses
ufshcd_err_handling_prepare() (and blk_mq_quiesce_tagset()) and calls
ufshcd_link_recovery() directly, which can overlap with
ufshcd_set_dev_pwr_mode() submitting START_STOP or another in-progress
ufshcd_queuecommand():

CPU0 (submission)                 CPU1 (ufshcd_err_handler)
ufshcd_queuecommand()             if (hba->pm_op_in_progress)
  ufshcd_send_command()             ufshcd_link_recovery()
    spin_lock_irqsave(&sq_lock)       ufshcd_host_reset_and_restore()
    lrbp->mcq_pending =3D true            ...
                                        ufshcd_mcq_force_compl_one()
                                          spin_lock_irqsave(&cq_lock)
                                          if (lrbp->mcq_pending)
                                            lrbp->mcq_pending =3D false
                                            ufshcd_release_scsi_cmd()
                                            scsi_done(cmd)  <-- DMA unmap
    memcpy(dest, src, utrd_size)
    ufshcd_inc_sq_tail(hwq)         <-- submits after unmap/completion
    spin_unlock_irqrestore(&sq_lock)

In the reverse order, ufshcd_mcq_force_compl_one() can observe
lrbp->mcq_pending =3D=3D false just before ufshcd_send_command() sets it,
leaving the request submitted to a resetting controller until it times
out.

[ ... ]

> @@ -6146,10 +6152,14 @@ static bool ufshcd_mcq_force_compl_one(struct req=
uest *rq, void *priv)
>  	 * them explicitly.
>  	 */
>  	scoped_guard(spinlock_irqsave, &hwq->cq_lock) {
> -		if (!test_bit(SCMD_STATE_COMPLETE, &cmd->state)) {
> -			set_host_byte(cmd, DID_REQUEUE);
> +		/* scsi_timeout() can set SCMD_STATE_COMPLETE before any CQE. */
> +		if (lrbp->mcq_pending) {
> +			lrbp->mcq_pending =3D false;
>  			ufshcd_release_scsi_cmd(hba, cmd);
> -			scsi_done(cmd);
> +			if (!test_bit(SCMD_STATE_COMPLETE, &cmd->state)) {
> +				set_host_byte(cmd, DID_REQUEUE);
> +				scsi_done(cmd);
> +			}
>  		}
>  	}

[Severity: Low]
Should ufshcd_eh_timed_out() also check and clear lrbp->mcq_pending under
hwq->cq_lock when completing a command in MCQ mode?

When a reserved device-management command times out while
hba->pm_op_in_progress is true, ufshcd_link_recovery() runs
ufshcd_mcq_force_compl_one(), which skips reserved requests.
ufshcd_eh_timed_out() then completes the command via scsi_done() without
clearing lrbp->mcq_pending, leaving the retired tag with stale
mcq_pending =3D=3D true.

For regular SCSI commands in MCQ mode, ufshcd_eh_timed_out() also lacks an
ownership check parallel to ufshcd_clear_outstanding_reqs() in SDB mode:

drivers/ufs/core/ufshcd.c:ufshcd_eh_timed_out() {
	...
	if (!test_bit(SCMD_STATE_COMPLETE, &scmd->state)) {
		if (!hba->mcq_enabled) {
			struct request *rq =3D scsi_cmd_to_rq(scmd);

			if (!ufshcd_clear_outstanding_reqs(hba, BIT(rq->tag)))
				return SCSI_EH_DONE;
		}
	...
}

If blk_should_fake_timeout() causes scsi_done() to return without setting
SCMD_STATE_COMPLETE after ufshcd_compl_one_cqe() or
ufshcd_mcq_force_compl_one() already released the command,
ufshcd_eh_timed_out() calls ufshcd_release_scsi_cmd() a second time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ufs-mcq-qc=
om-fixes-v1-0-dd133bd72a8e@foxmail.com?part=3D1
