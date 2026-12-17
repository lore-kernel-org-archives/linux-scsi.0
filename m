Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498669;
	b=akapDZ4EjDTTJgrHXnhBKzQjhHMhIPeEx41wS5qHTJ9J3611MjmlgJ+m3NILsZgwtqG0
	 J31BKYfWYrrzQzKdLEa6M5QjZNGl/nxeHJYMzZH3ABMyYGbJ7ZjvHp7ND2x68clyIOC00
	 mFYefVrif0n34ZymoUWjx0E4zQMtkObgE64aur0ENnCE2hlcbpiSIrORZ064AAIRwBXuS
	 d03+VAYgA5sL0x4otRPXg0gG5PCLG0DwBCGSz/Xf/uDge88ejLJNYadfeUE6v+7stBUOP
	 6Zelxo5xSjjA3iyh2OmNpstE5j3zORHGJhdk4bS+S2+HjZPzTa6HcLPpvYYUrPdLZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Eas7eZldw6Qlq8XZZPziDgdjuyleB1UtSoy8S8ls9w=;
	b=TIDSg1lZnhJXk2ON4mgfrcu9B4VzxN7XfvCKpOIHzxJaymvE/skkxx1n+IVmRgEzo8ee
	 tYi+SQwtHCy0Hm4dc/Gyg9KZYpZcMLMNPFki6blBPYgz1sXKQmbTwVULWLc5cTzcWQ1on
	 5nF0b1aOSwdQsx4MrxTVQ0ISHrxYgWymR7ry6WxsSf7CuXifg0Jzocif5CFGIKoYXbviJ
	 6w7ieNYQD2xMae7ZiC0t1lNbMhQ0a7V7VScq3zVLDxgHR3bIw5FDHzmJ0ejeKVGdG+qPw
	 xmkOhAQKB5z5I0IfjF6hqWOhyH3Q4T8xVZ2F3ulVchAULNfqaEq9aQvJYjb/TTpaywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBbpLzzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FAE606A33E
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 09:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBbpLzzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6670D1F01564;
	Thu, 17 Dec 2026 09:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498668;
	bh=+Eas7eZldw6Qlq8XZZPziDgdjuyleB1UtSoy8S8ls9w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SBbpLzzU/QsclB7EM8XTjNKpHDXntCqYq6xt8XQhwGTqaciZ6pu6SR6pncA1y/2GA
	 Pl3ZNacNm+djzsDuAGFBIsiOBovqKY5kNPhRdCOcuoQ07L0vXB4264OQ+s7KLB1yP8
	 UYB1Cxz0+ntYUtbu8vpJsPM8e8dKz5kMDEp4KUV0hcQbbJdziHJgHAGrq1Wi4r2/mS
	 UBX2MZub3XRaaYLScwT18c2Mj0pBBjUKlcMKDF8ChHHUD+PMuDYZTqtyRBYyBiVtvN
	 fxxH9stA+w+SLpOrg000FCx1bXqlCzn0OhyBrtGs8cUvcpCiu1j+/PM+suFHEtlFt0
	 mfDlxPVa0MOhQ==
Message-ID: <sashiko-outbox-274868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] scsi: ufs: core: Fix PM recovery after failed
 runtime resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
References: <cover.1797408126.git.powenkao@google.com>
 <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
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
Date: Thu, 17 Dec 2026 09:11:08 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] scsi: ufs: __ufshcd_wl_resume() misses UFSHCD_STATE_ERROR in
  guard and EH
- [High] scsi: ufs: W-LUN runtime resume retry underflows request_queue
  pm_only
- [Medium] scsi: ufs: shutting_down race in __ufshcd_wl_resume() causes
  W-LUN UAF
- [Medium] scsi: ufs: ufshcd_recover_pm_error() bypasses genpd and host
  runtime_resume
- [Medium] scsi: ufs: shutdown and remove do not flush eh_work before
  W-LUN resume
- [Medium] scsi: ufs: disabling W-LUN RPM in EH breaks
  __ufshcd_suspend_prepare()
- [Medium] scsi: ufs: host_sem vs device_lock AB-BA deadlock in
  ufshcd_remove()
- [Low] scsi: ufs: unlocked plain read of ufshcd_state in
  __ufshcd_wl_resume()
--

commit 717fe808141ded74e49504a1d694f6367e8beb29
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Fix PM recovery after failed runtime resume

This commit updates UFS error handling and W-LUN runtime resume to
schedule fatal EH on resume failures, fast-fail retried W-LUN resumes
while fatal EH is scheduled, disable W-LUN runtime PM during EH, and
activate suspended HBA/W-LUN devices and queues in
ufshcd_recover_pm_error().

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 5ebfb43ab4671..b4c0c1536bd05 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6891,6 +6891,8 @@ static void ufshcd_err_handling_prepare(struct ufs_=
hba *hba)
>  	 */
>  	pm_runtime_get_sync(hba->dev);
>  	ufshcd_rpm_get_sync(hba);
> +	/* Skip pending resume before reset. */
> +	__pm_runtime_disable(&hba->ufs_device_wlun->sdev_gendev, false);
>  	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
>  	    hba->is_sys_suspended) {
>  		enum ufs_pm_op pm_op;

[Severity: High]
Does calling ufshcd_rpm_get_sync(hba) before __pm_runtime_disable()
underflow request_queue.pm_only on every failed W-LUN runtime resume?

When the initial __ufshcd_wl_resume() fails, sdev_runtime_resume() still
calls blk_post_runtime_resume(q), which sets q->rpm_status to RPM_ACTIVE
and decrements q->pm_only from 1 to 0 while wlun_dev stays RPM_SUSPENDED
with runtime_error =3D=3D 0.  Calling ufshcd_rpm_get_sync(hba) here trigger=
s a
second sdev_runtime_resume() into the new -EIO fast-fail path.

Without commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active") in this tree,
blk_pre_runtime_resume() unconditionally resets q->rpm_status to
RPM_RESUMING, so blk_post_runtime_resume() calls blk_clear_pm_only(q) a
second time.  That underflows q->pm_only to -1, triggers
WARN_ON_ONCE(pm_only < 0), and leaves non-PM requests to ufs_device_wlun
stalled in blk_queue_enter().

[Severity: Medium]
Does disabling W-LUN runtime PM here defeat the -EIO abort in
__ufshcd_suspend_prepare() and leave hardware active across system sleep?

When runtime_error =3D=3D 0 and disable_depth > 0 on an RPM_SUSPENDED W-LUN,
rpm_resume() returns -EACCES without calling __ufshcd_wl_resume().
__ufshcd_suspend_prepare() explicitly ignores -EACCES and lets system
suspend proceed:

CPU0 (eh_wq)                      CPU1 (system suspend)
ufshcd_err_handling_prepare()
  __pm_runtime_disable(wlun, ...)
  ufshcd_vops_resume()
                                  __ufshcd_suspend_prepare()
                                    ufshcd_rpm_resume() -> -EACCES
                                  ufshcd_wl_system_suspend()
                                    down(&hba->host_sem)  <-- blocks
ufshcd_reset_and_restore() fails
ufshcd_err_handling_unprepare()
  pm_runtime_enable(wlun)
up(&hba->host_sem)
                                    pm_runtime_suspended(dev) =3D=3D true
                                    goto out  <-- skips suspend

If reset and restore fails (skipping ufshcd_recover_pm_error()),
ufshcd_wl_system_suspend() sees pm_runtime_suspended(dev) as true, sets
is_sys_suspended =3D true, and returns 0 with clock scaling and the vendor
resources enabled by ufshcd_vops_resume() still active during system
sleep.

[ ... ]

> @@ -6959,27 +6963,48 @@ static void ufshcd_recover_pm_error(struct ufs_hb=
a *hba)
>  	hba->is_sys_suspended =3D false;
> =20
>  	/*
> -	 * Ensure the parent's error status is cleared before proceeding
> -	 * to the child, as the parent must be active to activate the child.
> +	 * Ensure the parent's error or suspended status is cleared before
> +	 * proceeding to the child, as the parent must be active to activate
> +	 * the child. A failed runtime resume leaves RPM_SUSPENDED with
> +	 * runtime_error =3D=3D 0.
>  	 */
> -	if (hba->dev->power.runtime_error) {
> -		/* hba->dev has no functional parent thus simplily set RPM_ACTIVE */
> -		pm_runtime_set_active(hba->dev);
> -		resume_sdev_queues =3D true;
> +	if (hba->dev->power.runtime_error ||
> +	    !pm_runtime_active(hba->dev)) {
> +		struct device *parent =3D hba->dev->parent;
> +
> +		if (parent)
> +			pm_runtime_get_sync(parent);
> +		__pm_runtime_disable(hba->dev, false);
> +		if (!pm_runtime_set_active(hba->dev))
> +			resume_sdev_queues =3D true;
> +		pm_runtime_enable(hba->dev);
> +		if (parent)
> +			pm_runtime_put_sync(parent);
>  	}

[Severity: Medium]
Can calling pm_runtime_set_active(hba->dev) on !pm_runtime_active(hba->dev)
desynchronize genpd and host driver PM state?

!pm_runtime_active(hba->dev) is true here when pm_runtime_get_sync(hba->dev)
in ufshcd_err_handling_prepare() failed, after genpd_runtime_resume()
rolled back (genpd_stop_dev(), genpd_power_off(),
genpd_drop_performance_state()) or a host runtime_resume callback failed or
never ran.  ufshcd_err_handling_prepare() does not run genpd or the host
dev_pm_ops.runtime_resume callback.

If ufshcd_reset_and_restore() still succeeds and this block marks hba->dev
RPM_ACTIVE, the next runtime suspend calls genpd_stop_dev() a second time,
overwrites rpm_pstate with 0, and underflows clock or PHY runtime PM
counts in host drivers such as ufs_rockchip_runtime_suspend()
(host->ref_out_clk) and ufs_mtk_runtime_suspend() (host->phy_dev).

[ ... ]

> @@ -10607,6 +10632,10 @@ static int __ufshcd_wl_resume(struct ufs_hba *hb=
a, enum ufs_pm_op pm_op)
>  	int ret;
>  	enum uic_link_state old_link_state =3D hba->uic_link_state;
> =20
> +	/* Fail retries fast while runtime_error is 0; fatal EH recovers PM. */
> +	if (hba->ufshcd_state =3D=3D UFSHCD_STATE_EH_SCHEDULED_FATAL)
> +		return -EIO;
> +
>  	WRITE_ONCE(hba->pm_op_in_progress, true);

[Severity: High]
Does this fast-fail guard miss UFSHCD_STATE_ERROR?

When Hibern8 exit fallback (ufshcd_link_recovery()) or link-off resume
(ufshcd_reset_and_restore()) fails inside __ufshcd_wl_resume(), it sets
hba->ufshcd_state =3D UFSHCD_STATE_ERROR.  ufshcd_force_error_recovery() ->
ufshcd_schedule_eh_work() is then a no-op because it checks
hba->ufshcd_state !=3D UFSHCD_STATE_ERROR, so eh_work is never queued and
ufshcd_state remains UFSHCD_STATE_ERROR.

Because wlun_dev stays RPM_SUSPENDED with runtime_error =3D=3D 0, later res=
ume
retries bypass this guard.  On a transient failure, a retry resets
ufshcd_state to UFSHCD_STATE_RESET and activates W-LUN without
ufshcd_recover_pm_error() running, leaving consumer LUNs stalled in
blk_queue_enter(); on a permanently dead HBA, every retry re-runs
ufshcd_vops_resume() and full reset loops.

[Severity: Low]
Is this unlocked plain read of hba->ufshcd_state a data race?

Writers such as ufshcd_schedule_eh_work() and ufshcd_err_handler() update
hba->ufshcd_state under hba->host->host_lock, while __ufshcd_wl_resume()
reads it without host_lock or READ_ONCE().  Besides being a KCSAN data
race, if ufshcd_schedule_eh_work() sets UFSHCD_STATE_EH_SCHEDULED_FATAL
between this check and WRITE_ONCE(hba->pm_op_in_progress, true),
__ufshcd_wl_resume() misses the fast-fail path and runs
ufshcd_vops_resume() and Hibern8 exit unnecessarily before failing.

[ ... ]

> @@ -10704,6 +10731,11 @@ static int __ufshcd_wl_resume(struct ufs_hba *hb=
a, enum ufs_pm_op pm_op)
>  	if (!ret)
>  		ufshcd_clk_gating_resume(hba);
>  	WRITE_ONCE(hba->pm_op_in_progress, false);
> +	if (ret) {
> +		ufshcd_update_evt_hist(hba, UFS_EVT_WL_RES_ERR, (u32)ret);
> +		if (!hba->shutting_down)
> +			ufshcd_force_error_recovery(hba);
> +	}
>  	return ret;
>  }

[Severity: Medium]
Can the unlocked check of hba->shutting_down here race with ufshcd_remove()
and cause a use-after-free of hba->ufs_device_wlun in ufshcd_err_handler()?

In runtime PM context, __ufshcd_wl_resume() holds neither hba->host_sem
nor hba->host->host_lock, while ufshcd_remove() sets hba->shutting_down
under host_sem and later calls scsi_remove_host() without flushing
hba->eh_work:

CPU0 (runtime PM / eh_wq)         CPU1 (ufshcd_remove)
__ufshcd_wl_resume() fails
  !hba->shutting_down =3D=3D true
                                  down(&hba->host_sem)
                                  hba->shutting_down =3D true
                                  up(&hba->host_sem)
                                  ufshcd_rpm_get_sync()  <-- waits
  ufshcd_force_error_recovery()
  return -EIO
                                  scsi_remove_host()
                                    ufshcd_sdev_destroy()
                                      hba->ufs_device_wlun =3D NULL
                                      ... frees sdev
ufshcd_err_handler()
  ufshcd_rpm_get_noresume(hba)  <-- NULL deref / use-after-free

ufshcd_err_handler() dereferences hba->ufs_device_wlun before acquiring
host_sem or checking hba->shutting_down, and destroy_workqueue(hba->eh_wq)
does not run until ufshcd_hba_exit().

[ ... ]

> @@ -11044,6 +11076,10 @@ static void ufshcd_wl_shutdown(struct scsi_devic=
e *sdev)
>   */
>  void ufshcd_remove(struct ufs_hba *hba)
>  {
> +	down(&hba->host_sem);
> +	hba->shutting_down =3D true;
> +	up(&hba->host_sem);
> +
>  	if (hba->ufs_device_wlun)
>  		ufshcd_rpm_get_sync(hba);
>  	ufs_hwmon_remove(hba);

[Severity: Medium]
Should ufshcd_remove() and ufshcd_wl_shutdown() flush hba->eh_work after
setting hba->shutting_down and before calling ufshcd_rpm_get_sync(hba)?

If a failed W-LUN runtime resume just queued eh_work with
UFSHCD_STATE_EH_SCHEDULED_FATAL and shutdown or removal runs before
eh_work clears that state in ufshcd_err_handler(), ufshcd_rpm_get_sync(hba)
hits the new -EIO fast-fail path and leaves W-LUN suspended.  In
ufshcd_wl_shutdown(), __ufshcd_wl_suspend(hba, UFS_SHUTDOWN_PM) then fails
with -EBUSY, skipping START_STOP(UFS_POWERDOWN_PWR_MODE) and
ufshcd_suspend(hba); in ufshcd_remove(), sd_remove() fails to resume the
supplier W-LUN, marking consumer disks dead and skipping cache sync.

[Severity: Medium]
Does acquiring hba->host_sem in ufshcd_remove() introduce an ABBA deadlock
with device_lock(hba->dev) during system suspend/resume?

ufshcd_wl_system_suspend() acquires hba->host_sem and holds it across
device_suspend(hba->dev) and device_resume(hba->dev) until
ufshcd_wl_resume() releases it, whereas ufshcd_remove() is invoked under
device_lock(hba->dev) by device_release_driver_internal():

CPU0                              CPU1
----                              ----
lock(&hba->host_sem)
                                  lock(&hba->dev->mutex)
lock(&hba->dev->mutex)
                                  lock(&hba->host_sem)

 *** DEADLOCK ***

CPU0: ufshcd_wl_system_suspend() ... device_resume(hba->dev)
CPU1: pciehp_ist() -> device_release_driver_internal() -> ufshcd_remove()

If a hot-pluggable PCIe UFS controller is unplugged or replaced during
system sleep, pciehp_resume_noirq() wakes non-freezable pciehp_ist()
before child hba->dev resumes, hanging system resume and hotplug removal
indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408126.gi=
t.powenkao@google.com?part=3D5
