Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942938;
	b=3rLZz3nX+6MTGvctBcoFwrjHs+ri1yZ8KyvECRo+VLQluB8sTZA6ugy3lDPA0u+gtO2w
	 vuEchsAT6tqfgWGYY0+k6YjGu4CsPP6O/XRQLK6c879KZjbwhoRRKZtfMZGwXa2z+INyT
	 Sx1xK1xmUJuTNY7rNKNLKmRIjpjnvY7QCzElUqZHLGsZx1jKrDIeoT64ZGaRovigyp6gG
	 HuD1K4kIcOS4euPTZHV5XW1buQK2D6uaPr2kRl0xBy4//fkygctLDVuX/ZgSavjRi+Amq
	 QaZrfahHx4oThb8A7a3QjWePaHfPncjmuhv3IwjZ+aIp3A6vBra4qY42S3toWknFPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dSne7FVX7oW0+ooU98YEl5peo1fNyWOpu/DDM4zP4E8=;
	b=g9vlY4EbjKDA5Z5saAISRy2qIxJtVbpAVMWV/7t0A38Qd0uPO+Y+8keCk6ybPI4sYM+a
	 a5xTrMlaj0sFCzrDXF1ChFNs7rv0x6/HAm3DPNT9OBtbTzJRp2BnPYFdsE/yo8/SpRI+i
	 IvE/ZlH4cgnbzVwP6Th7b+iLX4IEonLOERShd78QDSx//DM8/47KRa8+4054KL+dV8HOy
	 XiAIMguHNFAXUqezV/Sy6HieQgKQV3AG2sWBFraQ/zQk8JT7/T+THFxnGknsRLkzenhKg
	 kxvDgc5hnPpwq/Tmd0OpTqHShAYfgNQxPCPIFZZO2OmBwdauLyEiOjgr6oNjshl4EUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ5kBtSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2861606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ5kBtSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F791F000D9;
	Tue, 22 Dec 2026 12:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942938;
	bh=dSne7FVX7oW0+ooU98YEl5peo1fNyWOpu/DDM4zP4E8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZQ5kBtSaTPpILILSGtEUoKrlX2Cfn4RbK0zKBhBrys09stE7t0u9abTYe0K7JEZoj
	 IAemMtshiTlbF+gGz25mPw9wL9j3kmaOw4RtiQ17AAvsxcPBucqC7cWlKQM9UqcqO+
	 XqLKKPq7cKtR7fWnJhrF9SVLmJpkdBZUPhyKglVo6bCND3KaL6W8qB2MtDJ+NkCvJ8
	 /NoQOAIvOMVZoPPSua8Su8IDaBLjPilTdmJDnuvnrSsna6vFyni7Fa/fvKlUUHDPqJ
	 o0xoKfoD8FXzGLsQ++dW1I1UebAUNJp045Rxfgq441tRWHLlYj3IdF40btaNHicsF2
	 JHIiQINngx6vA==
Message-ID: <sashiko-outbox-284269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] scsi: ufs: core: Disable W-LUN runtime PM during
 error handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-8-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-8-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:35:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: W-LUN PM disable lets rpm_get_suppliers() resume
  consumer LUNs
- [Medium] scsi: ufs: W-LUN PM disable makes __ufshcd_suspend_prepare()
  skip suspend
--

commit 34ce4311164d5a65b8437c97b01a459b3d19df30
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Disable W-LUN runtime PM during error handling

This commit disables runtime PM on hba->ufs_device_wlun in
ufshcd_err_handling_prepare() and re-enables it in
ufshcd_err_handling_unprepare() to prevent concurrent W-LUN runtime
resumes while error handling is running.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index dbebe78e31639..aa920939e1dfb 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6896,6 +6896,8 @@ static void ufshcd_err_handling_prepare(struct ufs_=
hba *hba)
>  	 */
>  	pm_runtime_get_sync(hba->dev);
>  	ufshcd_rpm_get_sync(hba);
> +	/* Block concurrent W-LUN runtime resume until unprepare(). */
> +	__pm_runtime_disable(&hba->ufs_device_wlun->sdev_gendev, false);
>  	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
>  	    hba->is_sys_suspended) {
>  		enum ufs_pm_op pm_op;

[Severity: Medium]
Can disabling runtime PM on hba->ufs_device_wlun allow consumer SCSI LUNs
to transition to RPM_ACTIVE while the W-LUN supplier is still
RPM_SUSPENDED?

Consumer LUNs are linked to ufs_device_wlun with DL_FLAG_PM_RUNTIME in
ufshcd_setup_links().  When disable_depth is non-zero on an RPM_SUSPENDED
supplier, pm_runtime_get_sync() returns -EACCES, which rpm_get_suppliers()
explicitly treats as success:

drivers/base/power/runtime.c:rpm_get_suppliers() {
	...
	retval =3D pm_runtime_get_sync(link->supplier);
	/* Ignore suppliers with disabled runtime PM. */
	if (retval < 0 && retval !=3D -EACCES) {
		pm_runtime_put_noidle(link->supplier);
		return retval;
	}
	refcount_inc(&link->rpm_active);
	...
}

CPU0 (eh_work)                    CPU1 (consumer LUN resume)
ufshcd_err_handling_prepare()
  __pm_runtime_disable(wlun_dev)
                                  sdev_runtime_resume()
                                    rpm_get_suppliers()
                                      pm_runtime_get_sync(wlun_dev)
                                        returns -EACCES (ignored)
                                      refcount_inc(&link->rpm_active)
                                    sd_resume_common() -> 0
                                    blk_post_runtime_resume()
                                      <-- consumer RPM_ACTIVE while
                                          wlun_dev is RPM_SUSPENDED

When manage_runtime_start_stop is unset, sd_resume_common() returns 0
without queuing a SCSI command, so blk_mq_quiesce_tagset() does not block
it and the consumer queue clears pm_only while the host is resetting.

If error handling fails or skips reset, ufshcd_err_handling_unprepare()
re-enables runtime PM on ufs_device_wlun while it remains RPM_SUSPENDED
with usage_count pinned by link->rpm_active.  Future I/O on that
RPM_ACTIVE consumer then never resumes the W-LUN.

[Severity: Medium]
Does disabling W-LUN runtime PM also cause a racing system suspend to skip
__ufshcd_wl_suspend()?

__ufshcd_suspend_prepare() runs without hba->host_sem.  With disable_depth
non-zero, pm_runtime_suspended() in ufshcd_rpm_ok_for_spm() returns false,
forcing a call to ufshcd_rpm_resume(), whose -EACCES return is ignored:

drivers/ufs/core/ufshcd.c:__ufshcd_suspend_prepare() {
	...
	if (!rpm_ok_for_spm || !ufshcd_rpm_ok_for_spm(hba)) {
		/* RPM state is not ok for SPM, so runtime resume */
		ret =3D ufshcd_rpm_resume(hba);
		if (ret < 0 && ret !=3D -EACCES) {
			ufshcd_rpm_put(hba);
			return ret;
		}
	}
	...
}

CPU0 (eh_work, holds host_sem)    CPU1 (system suspend)
ufshcd_err_handling_prepare()
  __pm_runtime_disable(wlun_dev)
                                  __ufshcd_suspend_prepare()
                                    ufshcd_rpm_ok_for_spm() -> false
                                    ufshcd_rpm_resume() -> -EACCES
                                    returns 0 (ignores -EACCES)
                                  ufshcd_wl_system_suspend()
                                    down(&hba->host_sem) [blocks]
ufshcd_err_handling_unprepare()
  pm_runtime_enable(wlun_dev)
  up(&hba->host_sem)
                                    pm_runtime_suspended(dev) -> true
                                      <-- skips __ufshcd_wl_suspend()

Instead of aborting system suspend on a failed W-LUN resume, suspend
proceeds.  If error handling leaves ufs_device_wlun in RPM_SUSPENDED
(for example after reset fails or is skipped), ufshcd_wl_system_suspend()
sees pm_runtime_suspended(dev) as true once host_sem is released.

It then skips __ufshcd_wl_suspend() and marks hba->is_sys_suspended =3D tru=
e,
leaving the UFS device in a mismatched power state during system sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D7
