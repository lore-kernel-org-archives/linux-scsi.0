Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635172;
	b=zVkUzImxI20JpY40JRrqOHyZjBlN9pO7fpNIJOvHGxZSwr+kd2ff5gLEFzpvCp7GN8Mw
	 TW/U3jGPCiVv011VhT6/iHDSBBaXeycdTi+aIL8LiBQyJ4WCp+qzi9m+yZN/bItFNuPlz
	 gI0cjPg4+SBRLUALMkMGoDUcyRGLHAOa83Usq3U4YLtlOcQ++jjbzRkXZyiUmYCCGtbaJ
	 bWyzs7aWYRDr8wMbBDE8wmZ1R+tUR5ZBjfD2Rz1MDlreldZhskBTH8hAW45LcU6bopRA6
	 J9UEoWRIxojS4V6W8ly1C/kD/yQrBh59BNg2/uH5ySfvUQP0EUqYdtLszpjXTgVc0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LMQsPhW18PmJPks47uS2aREaIRrOuQ7srx2c/RAy57M=;
	b=P3OKGKUfjZAhhKbOJOPyoVr9exe9qmI6PXJX1N6sewr4wnNdw+QsH3v/c0/ruYVLzS/4
	 Yvtet0OlQDHj5O3uV4etamBSb6BdcSgvScTZCLoJhwWXuLd4PPXqFObVQv5E0lVks3rmk
	 pPpd7c1H+uAmqyzDKFwM0bqGC6nn0WrLuTPGuUp6IKhdsVHXy0yFzIZZYvCVmVfznK2sE
	 Ry99cun3Ustq6jfzMAKcPFcRQyYA1VYSPkTd9lyVnN8EH4xofA6TTc0GCNoY+DGq1e7vm
	 FK7YCY1cSR9Sicfnu7KwQhPWyIr5O15dIb3vOmIqNYytf58ztskci8kezOkNgrnMZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvGcV12t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7965B606A31F;
	Wed, 30 Dec 2026 12:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvGcV12t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5D71F000D9;
	Wed, 30 Dec 2026 12:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635172;
	bh=LMQsPhW18PmJPks47uS2aREaIRrOuQ7srx2c/RAy57M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvGcV12tCRvYfXHx3rmleR9p+TmvOwZxPIzsjjX8pfiCiPatIMjOKfNRgCUlGmjNm
	 LzAz51A/JPYzZnoGW38Wj810vA24MLAcNHXbo6PGP5sc3WVSXZoTdzQuYWudgHd4yM
	 fikyVkRLXXnFXUfBSMdAltXB+E0CSQnWFFxehNxoiH8ZPnFCcg5S85JhGs8nZvlDmW
	 S9dLhII/Owtg9JCDyHnD1oZJMTO+6+B78Vibqs1e55YlgAa3SfkLvHAzMKbI89rnAa
	 KbsKS8DVhgtnYoolagdB9M0k2ZnVfBtxiAZvWXme3P8B4b67UND/HuYZQVNQQUU/lD
	 gizbWUwnLbK3g==
Message-ID: <sashiko-outbox-292816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] scsi: ufs: propagate OPP and clock scaling errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sirius Crimson" <crimson1984@foxmail.com>
Cc: linux-scsi@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-3-dd133bd72a8e@foxmail.com>
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
 <20261230-ufs-mcq-qcom-fixes-v1-3-dd133bd72a8e@foxmail.com>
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
Date: Wed, 30 Dec 2026 12:52:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] scsi: ufs: ufshcd_scale_clks() forces EH while
  pm_op_in_progress is set
- [Medium] scsi: ufs: positive UIC/UPMCRS status propagated to sysfs
  from Hibern8 exit
- [Low] scsi: ufs: commit message omits Fixes trailers for repaired bugs
- [Low] scsi: ufs: unlocked read of hba->ufshcd_state in
  ufshcd_devfreq_scale()
- [Low] scsi: ufs: unlocked read of devfreq->previous_freq in
  ufshcd_scale_clks()
--

commit a68e50292f4815513f960ec9f78b74e440a5d500
Author: Sirius Crimson <crimson1984@foxmail.com>

> scsi: ufs: propagate OPP and clock scaling errors
>
> Clock-scaling error paths across ufshcd and ufs-qcom drop failures and
> can leave the link stuck in Hibern8 with inconsistent timers:
>
> - ufs_qcom_opp_freq_to_clk_freq() returns 0 on lookup errors instead of
>   a negative errno, preventing callers from aborting scaling.
> - ufshcd_scale_clks() continues without forcing error recovery after a
>   partial rate change or after a POST_CHANGE failure (such as a failed
>   Hibern8 exit), and assumes hba->devfreq is non-NULL when rolling back
>   OPP rates.
> - ufshcd_devfreq_scale() ignores signed errors from
>   freq_to_gear_speed() and attempts gear rollback even when the host is
>   no longer operational.
> - ufshcd_host_reset_and_restore() ignores ufshcd_scale_clks() failures,
>   and ufs_qcom_clk_scale_notify() drops ufshcd_uic_hibern8_exit()
>   errors.
>
> Propagate these errors end to end:
>
> - Return signed long errnos from ufs_qcom_opp_freq_to_clk_freq() and
>   handle them in ufs_qcom_cfg_timers(), ufs_qcom_set_core_clk_ctrl(),
>   and ufs_qcom_freq_to_gear_speed().
> - Change ufs_hba_variant_ops->freq_to_gear_speed() and its sole in-tree
>   implementation (ufs-qcom) together to return int for bisectability.
> - Force error recovery in ufshcd_scale_clks() when the host is active
>   and either rate change or POST_CHANGE fails, and guard hba->devfreq
>   during OPP rollback.
> - Check UFSHCD_STATE_OPERATIONAL before rolling back gear on failed
>   scale-down in ufshcd_devfreq_scale().
> - Propagate ufshcd_scale_clks() errors in
>   ufshcd_host_reset_and_restore() and ufshcd_uic_hibern8_exit() errors
>   in ufs_qcom_clk_scale_notify().
>
> Tested on Xiaomi MIX Flip (SM8650, UFS 4.0 with ICE enabled).
>
> Codex was used to assist with drafting the patch and commit message;
> the changes were reviewed and verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This fixes several pre-existing bugs across ufshcd and ufs-qcom.  Should
the commit message include Fixes tags for the introducing commits?

  Fixes: 930bd77ebe3d ("scsi: ufs: core: Add OPP support for scaling clocks=
 and regulators")
  Fixes: 8c5bcb3daeef ("scsi: ufs: qcom: Map devfreq OPP freq to UniPro Cor=
e Clock freq")
  Fixes: 129b44c27c8a ("scsi: ufs: core: Enable multi-level gear scaling")
  Fixes: a0cea83332ae ("scsi: ufs: ufs-qcom: Enter and exit hibern8 during =
clock scaling")
  Fixes: a3cd5ec55f6c ("scsi: ufs: add load based scaling of UFS gear")

[ ... ]

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 105a8bddbb3de..3c25df0e81dba 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -1201,16 +1201,29 @@ int ufshcd_scale_clks(struct ufs_hba *hba, unsign=
ed long freq, bool scale_up)
>  		ret =3D ufshcd_opp_set_rate(hba, freq);
>  	else
>  		ret =3D ufshcd_set_clk_freq(hba, scale_up);
> -	if (ret)
> +	if (ret) {
> +		/*
> +		 * A partial rate change can leave the link in Hibern8 with
> +		 * inconsistent timers. Block dispatch before unquiescing.
> +		 */
> +		if (ufshcd_is_hba_active(hba))
> +			ufshcd_force_error_recovery(hba);
>  		goto out;
> +	}
> =20
>  	ret =3D ufshcd_vops_clk_scale_notify(hba, scale_up, freq, POST_CHANGE);
>  	if (ret) {
> -		if (hba->use_pm_opp)
> +		if (hba->use_pm_opp && hba->devfreq)
>  			ufshcd_opp_set_rate(hba,
>  					    hba->devfreq->previous_freq);

[Severity: Low]
Can this read of hba->devfreq->previous_freq race with
devfreq_set_target()?

Now that ufs_qcom_clk_scale_notify() propagates ufshcd_uic_hibern8_exit()
failures on POST_CHANGE, this rollback path is reachable from
ufshcd_retrain_tx_eq() -> ufshcd_scale_clks(hba, ULONG_MAX, true).  That
caller holds scan_mutex and clk_scaling_lock, but does not suspend
devfreq or hold hba->devfreq->lock.

CPU0 (devfreq_set_target)          CPU1 (ufshcd_retrain_tx_eq)
lock(&devfreq->lock)
  ufshcd_devfreq_target()
    ... drops clk_scaling_lock
                                   ufshcd_pause_command_processing()
                                   ufshcd_scale_clks(...)
                                     POST_CHANGE fails
  devfreq->previous_freq =3D new_freq
                                     read hba->devfreq->previous_freq
                                       <-- data race

This causes a data race with devfreq_set_target() and can roll back the
OPP to a stale or torn frequency on 32-bit hosts before error recovery
runs.

> -		else
> +		else if (!hba->use_pm_opp)
>  			ufshcd_set_clk_freq(hba, !scale_up);
> +		/*
> +		 * POST_CHANGE may fail in ufshcd_uic_hibern8_exit(), leaving
> +		 * the link stuck in Hibern8 while operational.
> +		 */
> +		if (ufshcd_is_hba_active(hba))
> +			ufshcd_force_error_recovery(hba);
>  		goto out;
>  	}

[Severity: Medium]
Can calling ufshcd_force_error_recovery() here (and on the rate-change
failure path above) race with an in-progress power management operation?

Both paths check only ufshcd_is_hba_active(hba) and not
!hba->pm_op_in_progress.  In ufshcd_err_handler(), when
hba->pm_op_in_progress is set, eh_work bypasses host_sem and
ufshcd_err_handling_prepare() and runs ufshcd_link_recovery()
immediately:

CPU0                  CPU1                   kworker (eh_work)
ufshcd_devfreq_scale()
  lock(devfreq->lock)
  ufshcd_scale_clks()
                      __ufshcd_wl_suspend()
                        pm_op_in_progress =3D true
                        ufshcd_clk_scaling_suspend()
                          blocks on devfreq->lock
  POST_CHANGE fails
  ufshcd_force_error_recovery()
                                             ufshcd_err_handler()
                                               if (pm_op_in_progress)
                                                 ufshcd_link_recovery()
                                                 <-- concurrent reset

This runs a full host and device reset concurrently with the clock-scaling
unwind and suspend/resume path, risking controller or UIC state
corruption.

[ ... ]

> @@ -1530,7 +1545,7 @@ static int ufshcd_devfreq_scale(struct ufs_hba *hba=
, unsigned long freq,
> =20
>  	ret =3D ufshcd_scale_clks(hba, freq, scale_up);
>  	if (ret) {
> -		if (!scale_up)
> +		if (!scale_up && hba->ufshcd_state =3D=3D UFSHCD_STATE_OPERATIONAL)
>  			ufshcd_scale_gear(hba, old_gear, true);
>  		goto out_unprepare;
>  	}

[Severity: Low]
Does this read of hba->ufshcd_state need to hold hba->host->host_lock?

Interrupt and error-handling paths such as ufshcd_schedule_eh_work()
update hba->ufshcd_state under host_lock, and other readers like
ufshcd_gate_work() acquire host_lock before checking it.  Reading it
unlocked here is a data race and leaves a window where the state changes
before ufshcd_scale_gear() runs.

[ ... ]

> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 82db9cc4f35b2..8d02cbf76ab02 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c

[ ... ]

> @@ -1993,7 +1997,7 @@ static int ufs_qcom_clk_scale_notify(struct ufs_hba=
 *hba, bool scale_up,
>  		}
> =20
>  		ufs_qcom_icc_update_bw(host);
> -		ufshcd_uic_hibern8_exit(hba);
> +		return ufshcd_uic_hibern8_exit(hba);
>  	}
> =20
>  	return 0;

[Severity: Medium]
Can ufshcd_uic_hibern8_exit() return a positive hardware status code here?

ufshcd_uic_hibern8_exit() -> ufshcd_uic_pwr_ctrl() returns positive
UPMCRS status codes (such as PWR_REMOTE through PWR_FATAL_ERROR) or
positive UIC command result codes on failure.  ufshcd_scale_clks() is
documented to return < 0 on failure, and sysfs store paths such as
ufshcd_clkscale_enable_store() ("return err ? err : count;") and
devfreq's set_freq_store() propagate that positive value directly back to
kernfs_fop_write_iter().

kernfs then treats the failure status as a successful write(2) returning
a positive byte count.  Converting a positive return value to a negative
errno such as -EIO would preserve the error contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ufs-mcq-qc=
om-fixes-v1-0-dd133bd72a8e@foxmail.com?part=3D3
