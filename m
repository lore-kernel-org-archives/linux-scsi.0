Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943545;
	b=M6ICNS2fAjrma7uwCT+LwV2VwROiG6lzguKZw6C3n9s9tMZbLOMhTA0GU3wyiEC5148x
	 3LM5YeL0+NjIYbWz7nAzNI1msmSh5JlTFI0Ma9fz3AjUh64urRUqexJiV6TSQPEoynvzQ
	 jiayS8XsH56DGxC78QhTbC9sXq+LnGr9sakiC3HO8x+G1IGQ5qxtlhmBJ03J1T6PlXMRT
	 EQyAuU/4r8L6vRufsOULmhqVTNzrax1wKtU3wb/ur0EAi7vwxnrScRlcEVHiNDpoUzA2H
	 mOzKFqUUeOCGrySv9+edOq9BXy42EqNFHTwaeNad1mk4uDvyQGjRZrYnEf5Ux+tzc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pkmk6n0v+5WvzOoB4e2S10HyPnjhJq7elkDMEPx3wv0=;
	b=JP9TLgUcuPa2yJM1DcM4rtGktFPjOwqfS733U1V77MRK2K+bgFGzIrHr0Fbz3ir/8G16
	 cHhsgyZ8Q1k636n23LAzkj0F9jF6Z7gTeAo5l6JUqwGzioObqquGvtnvVjsqX04Nzb8kZ
	 ar1KqCvFo7zrCca5LCCzG/WhGrTUBDUnm58rszAEcRqYYw82Ybx+VJ/n4Kl0YyOefxyfT
	 Tf8SG4+ztxHiWTCb6Jsvqx4p/UqMgYfTrzv640HHTn9jcM8jq8DaXIG9PRKPP9A6D77Ha
	 XbIA/Idp2tuo71cvZKuheHUNueLkeKhlNwvKttTnauQLO+nnKc6tyq578cvmFDFWWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hASwF8MR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBAF606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hASwF8MR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03A41F000D9;
	Tue, 22 Dec 2026 12:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943545;
	bh=pkmk6n0v+5WvzOoB4e2S10HyPnjhJq7elkDMEPx3wv0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hASwF8MRAJw0DTUTCGdmJ6f4aQty0rFb4Rqw1ACabvAohEgj6uw5M0EIrOOyOkAll
	 sN9z9SqiOyn2d+jyEhpcpsOP969MTF4sudbQelHyj8vYU//GEWA1komlkMjahKhyc2
	 6SsKGYdNY/ybXl66IYN7OatHLGluz1G9DGuSzakSJbeWjDCzw+mrCDjxkSMdU76W5o
	 bKjKkD3DLvdK8QB4B/eWy47Y9of1CYKFseX3fH/sg+MGv7Qo0QiJh+LPSJ2FvgFgmu
	 jzgwJj9Ch2ke0acmaSEjpT4evHbayPLOAxRwXqQlfhXWN8ACiYAZAaCVapkOPG8lGn
	 0NizteR6yikXA==
Message-ID: <sashiko-outbox-284296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during
 ufshcd_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-7-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-7-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:45:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: ufs: cancel_work_sync() in ufshcd_remove() deadlocks with
  resume
- [Medium] scsi: ufs: ufshcd_schedule_eh_work() skips ERROR state on
  shutting_down
- [Medium] scsi: ufs: ufshcd_err_handler() clobbers fatal state during
  ufshcd_remove()
--

commit 0c891b63892d14e49b5b2255624928a876c608ed
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Stop EH work during ufshcd_remove()

This commit sets hba->shutting_down under host_lock and cancels eh_work
synchronously at the start of ufshcd_remove(), gates
ufshcd_schedule_eh_work() on !hba->shutting_down, and clears any remaining
scheduled-EH state before tearing down the SCSI host.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 3d4b730394754..dbebe78e31639 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6847,7 +6847,7 @@ void ufshcd_schedule_eh_work(struct ufs_hba *hba)
>  	lockdep_assert_held(&hba->host->host_lock);
> =20
>  	/* handle fatal errors only when link is not in error state */
> -	if (hba->ufshcd_state !=3D UFSHCD_STATE_ERROR) {
> +	if (hba->ufshcd_state !=3D UFSHCD_STATE_ERROR && !hba->shutting_down) {
>  		if (hba->force_reset || ufshcd_is_link_broken(hba) ||
>  		    ufshcd_is_saved_err_fatal(hba))
>  			hba->ufshcd_state =3D UFSHCD_STATE_EH_SCHEDULED_FATAL;

[Severity: Medium]
Should fatal errors still transition hba->ufshcd_state to UFSHCD_STATE_ERROR
when hba->shutting_down is set?

ufshcd_remove() only converts UFSHCD_STATE_EH_SCHEDULED_FATAL before
ufshcd_rpm_get_sync() and scsi_remove_host(), while interrupts stay enabled
until ufshcd_disable_intr().  If a fatal link or controller error arrives
during teardown, ufshcd_schedule_eh_work() now returns without changing
hba->ufshcd_state.

Commands issued during scsi_remove_host() then see UFSHCD_STATE_OPERATIONAL
in ufshcd_queuecommand() and are submitted to the dead controller instead of
failing immediately with DID_ERROR.  They stall on SCSI timeouts and
escalate into SCSI EH, which calls ufshcd_issue_tm_cmd() on the already
destroyed hba->tmf_queue.

Setting hba->ufshcd_state =3D UFSHCD_STATE_ERROR on fatal errors when
hba->shutting_down is true (while still skipping queue_work()) would avoid
this.

[ ... ]

> @@ -11052,6 +11054,23 @@ static void ufshcd_wl_shutdown(struct scsi_devic=
e *sdev)
>   */
>  void ufshcd_remove(struct ufs_hba *hba)
>  {
> +	spin_lock_irq(&hba->host->host_lock);
> +	WRITE_ONCE(hba->shutting_down, true);
> +	spin_unlock_irq(&hba->host->host_lock);
> +	cancel_work_sync(&hba->eh_work);

[Severity: High]
Can cancel_work_sync(&hba->eh_work) deadlock with system resume by
transitively waiting on hba->host_sem?

ufshcd_wl_system_suspend() acquires hba->host_sem and holds it across system
sleep until ufshcd_wl_resume() releases it.  Because hba->eh_wq is not
WQ_FREEZABLE, an already-queued eh_work can run during sleep and block in
down(&hba->host_sem) before checking hba->shutting_down.

CPU0 (hot-remove)         CPU1 (eh_wq)              CPU2 (system resume)
-----------------         ------------              --------------------
device_lock(hba->dev)
ufshcd_remove()
  shutting_down =3D true
                          ufshcd_err_handler()
                            down(&hba->host_sem)
                            (held since suspend)
  cancel_work_sync(
    &hba->eh_work)
                                                    device_resume(hba->dev)
                                                      device_lock(hba->dev)
                                                      <-- blocks wl_resume()
                                                          from up(&host_sem)

 *** DEADLOCK ***

device_release_driver_internal() holds device_lock(hba->dev) across
ufshcd_remove(), while dpm_resume() must resume hba->dev before child
ufs_device_wlun can pass dpm_wait_for_superior() and release host_sem in
ufshcd_wl_resume().  Because host_sem is a semaphore, lockdep stays silent.

> +
> +	/*
> +	 * Clear any scheduled-EH state left by a cancelled eh_work so
> +	 * scsi_remove_host() commands do not loop on SCSI_MLQUEUE_HOST_BUSY
> +	 * in ufshcd_queuecommand().
> +	 */
> +	spin_lock_irq(&hba->host->host_lock);
> +	if (hba->ufshcd_state =3D=3D UFSHCD_STATE_EH_SCHEDULED_FATAL)
> +		hba->ufshcd_state =3D UFSHCD_STATE_ERROR;
> +	else if (hba->ufshcd_state =3D=3D UFSHCD_STATE_EH_SCHEDULED_NON_FATAL)
> +		hba->ufshcd_state =3D UFSHCD_STATE_OPERATIONAL;
> +	spin_unlock_irq(&hba->host->host_lock);

[Severity: Medium]
What happens if eh_work is already running for a fatal error when
ufshcd_remove() sets hba->shutting_down?

ufshcd_err_handling_should_stop() returns true once hba->shutting_down is
set.  When ufshcd_err_handler() stops early on that check, it resets
hba->ufshcd_state to UFSHCD_STATE_OPERATIONAL without recovering the link:

drivers/ufs/core/ufshcd.c:ufshcd_err_handler() {
    ...
	if (ufshcd_err_handling_should_stop(hba)) {
		if (hba->ufshcd_state !=3D UFSHCD_STATE_ERROR)
			hba->ufshcd_state =3D UFSHCD_STATE_OPERATIONAL;
    ...
}

The same happens if eh_work already moved to UFSHCD_STATE_RESET and jumps to
skip_err_handling.  By the time cancel_work_sync(&hba->eh_work) returns,
hba->ufshcd_state is already UFSHCD_STATE_OPERATIONAL, so this check does
not transition it to UFSHCD_STATE_ERROR.

Commands issued during scsi_remove_host() are then dispatched to the
unrecovered controller, time out, and escalate into SCSI EH against the
destroyed hba->tmf_queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D6
