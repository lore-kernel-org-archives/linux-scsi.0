Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862956;
	b=w8dJz1sevgT4ZD2g2j2i08Y/xxepODu9FWWX68nRPXHAHuUGK/o05X6xoqHTpdX4ab3Z
	 1sSqrbp0Zhu056vFSVXNbw5JQONNVv0DKv4BOsGv9u2BOjX+rjkxrX1eomVYnaieiLcdp
	 OyJYTk81mRO/pTEWO1wslNK6hroV5c+i5ecQcj1CjcmYs5o+pKXVgXXjJdt3TCwuoZP0S
	 c9wW0QiaLn1L6fJknx2GexVsF40or4lJCghcXb0l0adc/L9CmTkqtoeKntw3jV4FNRSlL
	 dgWP4sGvVMOjHEfnODwXLwie9U+JDmskG0cCZ6P3y5FyUNtGxoLs8ahsH/WMcnl3jSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nqZryXvbdIElbGXt0M0q6vFm9F2gxlkq+Yglule3Svc=;
	b=PHITVyhKKf34XGSmGFN22ePtTcdAp6/Sse14f7k7ufAnnA3rcK8ptoMnO8qfNrNwQ0hr
	 ys0OeWmoRQ3uiT7UQTmFi3pQd6r712f5hO/CpXJ6wZZs2Er+blu/GFY/YwYgJ2KC4gGjS
	 0UKeDVz6EcOoFg7U4k7nwJIdVphmEihtPOKSoVFx62XMfOsxnt5/6Y1Drvfo4x0OiMs70
	 SD61UcgzmJtPzZqvmOQd79Vx8Wwt0qJzvb7DTFmVktGQ2JIunT5KFinG5Rcfb6onklk4N
	 9tOOwY7yr3DEDnscSfhKC4+d1ptLUMp+HbI2cdykco8bUt+850AbG7Kad6kHKt7cQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQOwO5DN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B21606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 14:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQOwO5DN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEA21F000D9;
	Mon, 21 Dec 2026 14:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862956;
	bh=nqZryXvbdIElbGXt0M0q6vFm9F2gxlkq+Yglule3Svc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQOwO5DNL4CXiGdj4hxNWUO4BuPnU/zpBf0gSqoydGmVuWHxfmnt7S5GbBjy7wpCo
	 /udMhiIyWqlfVzmpjyuGNwgQVmkh504a4PJcyt1qGqTEEdbEEAsibcM2Tpcpsc1qbE
	 vk7Bt98uSZ7KST7bHWTbOkh1bIRxAF/p3vdHvoa4rJlMA62Xdo+6o8buT89uqEOW0C
	 5yWEJeEAVt0OyATsrWuZ5TndtU/1uN1mVU9mpoEurr2sGVYeAFBvWyR6DI02GnvTzu
	 zJKNhP+OaAEehvtcAjvh/Gk+iuRc+Pkfr5TsdVTmJk50NBmdObLttRRDaL4iSNNqCu
	 89S81+RyOBZ9g==
Message-ID: <sashiko-outbox-281797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal
 races with hotplug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261221140344.4310-1-zhujia.zj@bytedance.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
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
Date: Mon, 21 Dec 2026 14:22:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: mpt3sas: stopping watchdog early orphans shost_recovery
  during coredump
- [Medium] scsi: mpt3sas: unlocked remove_host access and TOCTOU
  dead-IOC kthread spawn
- [Medium] scsi: mpt3sas: mpt3sas_base_stop_watchdog() races with
  _mpt3sas_fw_work()
--

commit 1be0501eb9807288fd29fa0725e851d26315ea84
Author: Jia Zhu <zhujia.zj@bytedance.com>

scsi: mpt3sas: Fix use-after-free when dead IOC removal races with hotplug

This commit pins pci_dev and THIS_MODULE before spawning the dead-IOC
removal kthread, passes pdev instead of ioc, and checks
device_is_registered() under pci_rescan_remove_lock before removing the
device. It also stops the fault watchdog at the start of scsih_remove()
and scsih_shutdown().

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/m=
pt3sas_base.c
> index b33a3e49608dd..ee4716bd2fa90 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c

[ ... ]

> @@ -703,6 +700,10 @@ _base_fault_reset_work(struct work_struct *work)
> =20
> =20
>  	spin_lock_irqsave(&ioc->ioc_reset_in_progress_lock, flags);
> +	if (ioc->remove_host) {
> +		spin_unlock_irqrestore(&ioc->ioc_reset_in_progress_lock, flags);
> +		return;
> +	}
>  	if ((ioc->shost_recovery && (ioc->ioc_coredump_loop =3D=3D 0)) ||
>  			ioc->pci_error_recovery)
>  		goto rearm_timer;

[ ... ]

> @@ -740,15 +743,25 @@ _base_fault_reset_work(struct work_struct *work)
>  		 * take some time to execute.
>  		 */
>  		ioc->remove_host =3D 1;
> -		/*Remove the Dead Host */
> -		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
> -		    "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> -		if (IS_ERR(p))
> +		/* Remove the Dead Host */
> +		pdev =3D pci_dev_get(ioc->pdev);
> +		if (!pdev)
> +			return;
> +		if (!try_module_get(THIS_MODULE)) {
> +			pci_dev_put(pdev);
> +			return;
> +		}
> +		p =3D kthread_run(mpt3sas_remove_dead_ioc_func, pdev,
> +				"%s_dead_ioc_%d", ioc->driver_name, ioc->id);
> +		if (IS_ERR(p)) {
> +			module_put(THIS_MODULE);
> +			pci_dev_put(pdev);
>  			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc thread failed !!!!\n",
>  				__func__);
> -		else
> +		} else {
>  			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc thread success !!!!\n",
>  				__func__);
> +		}
>  		return; /* don't rearm timer */
>  	}

[Severity: Medium]
Can _base_fault_reset_work() still race with scsih_shutdown() on
ioc->remove_host and spawn mpt3sas_remove_dead_ioc_func() after shutdown
begins?

_base_fault_reset_work() reads ioc->remove_host under
ioc_reset_in_progress_lock, whereas scsih_remove(), scsih_shutdown(), and
_base_fault_reset_work() itself write ioc->remove_host =3D 1 without holding
that lock (a data race).  In addition, _base_fault_reset_work() drops the
lock before reading the doorbell and never rechecks ioc->remove_host before
calling kthread_run():

CPU0 (scsih_shutdown)             CPU1 (_base_fault_reset_work)
                                  spin_lock(&ioc->ioc_reset_in_progress_loc=
k)
                                  if (ioc->remove_host) // false
                                  spin_unlock(...)
ioc->remove_host =3D 1;
mpt3sas_base_stop_watchdog()
  cancel_delayed_work_sync() ...
                                  doorbell =3D=3D 0xffffffff
                                  ioc->remove_host =3D 1;
                                  kthread_run(mpt3sas_remove_dead_ioc_func)
                                  return
mpt3sas_base_free_irq()
mpt3sas_base_disable_msix()
  kfree(ioc->io_uring_poll_queues)
                                  mpt3sas_remove_dead_ioc_func()
                                    pci_stop_and_remove_bus_device(pdev)
                                      scsih_remove()
                                        mpt3sas_base_pause_mq_polling()
                                          <-- use-after-free

Because device_shutdown() does not unregister pdev,
device_is_registered(&pdev->dev) remains true and the kthread runs
scsih_remove() on the already-shut-down ioc, accessing freed
ioc->io_uring_poll_queues in mpt3sas_base_pause_mq_polling() and tearing
down with interrupts already freed.

Setting ioc->remove_host under ioc_reset_in_progress_lock and rechecking it
under the lock before calling kthread_run() would close both the data race
and this window.

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/=
mpt3sas_scsih.c
> index 04255286a2a69..43d0183abe68c 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> @@ -12559,6 +12559,7 @@ static void scsih_remove(struct pci_dev *pdev)
>  		return;
> =20
>  	ioc->remove_host =3D 1;
> +	mpt3sas_base_stop_watchdog(ioc);
> =20
>  	if (!pci_device_is_present(pdev)) {
>  		mpt3sas_base_pause_mq_polling(ioc);

[Severity: High]
Can stopping the watchdog here leave ioc->shost_recovery permanently set to
1 if removal runs during a firmware coredump?

When _base_fault_reset_work() first sees MPI2_IOC_STATE_COREDUMP, it sets
ioc->shost_recovery =3D 1, masks interrupts, and rearms the watchdog until
the coredump finishes or times out and mpt3sas_base_hard_reset_handler()
clears ioc->shost_recovery.  With this patch, scsih_remove() sets
ioc->remove_host =3D 1 and destroys the watchdog immediately, while
_base_fault_reset_work() exits early on ioc->remove_host, leaving
ioc->shost_recovery stuck at 1.

scsih_remove() then calls sas_remove_host() -> scsi_remove_host() ->
sd_shutdown(), which submits SYNCHRONIZE_CACHE or START_STOP.  On
MPI2.5/MPI2.6 controllers, _scsih_allow_scmd_to_device() still allows those
commands when ioc->remove_host is set, and scsih_qcmd() returns
SCSI_MLQUEUE_HOST_BUSY indefinitely because ioc->shost_recovery is 1,
deadlocking scsih_remove().

Even when sd_shutdown() does not block,
mpt3sas_device_remove_by_sas_address() and mpt3sas_expander_remove() return
early when ioc->shost_recovery is set, leaking all attached SAS device,
expander, and port allocations when scsi_host_put() frees ioc.

> @@ -12659,6 +12660,7 @@ scsih_shutdown(struct pci_dev *pdev)
>  		return;
> =20
>  	ioc->remove_host =3D 1;
> +	mpt3sas_base_stop_watchdog(ioc);
> =20
>  	if (!pci_device_is_present(pdev)) {
>  		mpt3sas_base_pause_mq_polling(ioc);
> @@ -12684,7 +12686,6 @@ scsih_shutdown(struct pci_dev *pdev)
>  	_scsih_ir_shutdown(ioc);
>  	_scsih_nvme_shutdown(ioc);
>  	mpt3sas_base_mask_interrupts(ioc);
> -	mpt3sas_base_stop_watchdog(ioc);
>  	ioc->shost_recovery =3D 1;
>  	mpt3sas_base_make_ioc_ready(ioc, SOFT_RESET);
>  	ioc->shost_recovery =3D 0;

[Severity: Medium]
Can moving mpt3sas_base_stop_watchdog() ahead of firmware_event_thread
teardown allow _mpt3sas_fw_work() to restart fault_reset_work_q?

If a reset during initial driver load queues
MPT3SAS_REMOVE_UNRESPONDING_DEVICES while ioc->is_driver_loading is still
1, _mpt3sas_fw_work() can pass its ioc->remove_host checks before
scsih_shutdown() runs:

CPU0 (scsih_shutdown)             CPU1 (_mpt3sas_fw_work)
                                  if (ioc->remove_host) // false
ioc->remove_host =3D 1;
mpt3sas_base_stop_watchdog()
  // fault_reset_work_q is NULL
_scsih_fw_event_cleanup_queue()
  cancel_work_sync() ...
                                  _scsih_complete_devices_scanning()
                                    mpt3sas_base_start_watchdog()
                                      <-- watchdog restarted and leaked
                                    ioc->is_driver_loading =3D 0;
mpt3sas_base_make_ioc_ready()

Neither _scsih_complete_devices_scanning() nor
mpt3sas_base_start_watchdog() checks ioc->remove_host.  With the later
mpt3sas_base_stop_watchdog() call removed from scsih_shutdown(), the
restarted fault_reset_work_q workqueue is leaked with an armed timer, and
_base_send_ioc_reset() sees is_driver_loading =3D=3D 0 and
fault_reset_work_q !=3D NULL so it skips waiting for coredump completion
during shutdown reset.

In both scsih_remove() and scsih_shutdown(), if the watchdog is already
running, mpt3sas_base_stop_watchdog() clears fault_reset_work_q =3D NULL and
drops ioc_reset_in_progress_lock before cancel_delayed_work_sync(), so a
concurrent mpt3sas_base_start_watchdog() can call INIT_DELAYED_WORK() on
the live delayed_work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221140344.4310=
-1-zhujia.zj@bytedance.com?part=3D1
