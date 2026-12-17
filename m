Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498293;
	b=naAzr460oRKPRMmay3KElFFDCbww7krO2M/Yej3dK7NWk2wN32GMjFMKECzJkhYiAtzB
	 KkUOSYBYLnYS4YCUXDXbwg1Ej0tJuf0YCtGNmEPSt0WpRRlNHc9EN/TsISyCPUh0ifi35
	 Sr0FhMhnSLba3LZDPXQ7zhQJJB63PeignxtzLAoHoQqQV2MbBVuWLODp7VcEraYcGnUN6
	 ixOetP5tkAyRZUfa8mUGmlZz01y13RY7AEjJgGP/qFNx0OBAZBe5ZD09vhCZy7PDPZbvv
	 fsQRqghFIsbVo6A/x/baa+MigOi4HwCy7nNmMvdMeV4Ly2mBzxG5YXGzwKbkvNRc5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHry1wVyxtA3lGoXD/QJu51OYv6Q6DfFzl4Bb86RR/Q=;
	b=didHs4q/K5Wvnfss5B3BVARe2mWXfERjSCSA5hBYlXwwa+dGKgtD/3ZTrgvSzDwhKpqF
	 HFINo20vKek3Au9nuU813UANSc+iEmuXtx+nVPpCz2PyTHjLu6Na4TITiDemTxeJsmy9C
	 itryTxYTsZrViPhZguO1+VAg5jTCvKaHLR8RVU8vXl8dC5sx8bjzTrbBPyhV11M7k+WFr
	 imli6xzGaBR3N4xKz1pIjSK0qm31wFpOn59n+Yw/A4e2XZn8STWPlVX0iGJDahn3Ba0Xa
	 fLLrXcB40DCEBfJanxZSRw34/sQIeqN1Hu/VdlTHeLsCQgkUj7WC+H87dzkjq4zDhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlGe+8iG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F41606A329
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 09:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlGe+8iG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF34B1F00936;
	Thu, 17 Dec 2026 09:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498293;
	bh=dHry1wVyxtA3lGoXD/QJu51OYv6Q6DfFzl4Bb86RR/Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZlGe+8iG/X6FEshShWCtwBUWqwgELn297NbwgVF6vEXSCTmSElZYNy7zjr1qglUKf
	 QRHDi1qc9jedb5c9QETEXu8Am906A/M9/a5eMMxcUCucZ50AvKvoKOKbPZBgfKq+C8
	 T8HiwWdofBMUqyOe6KXe09op9bpgE2G99URtIA19GNMNAuP9SmmFm0IHzT6nJh5PWU
	 B5GthjtAJqc4gK3apqM/RD9UWBN95/g+KCnbZqlweIkS62AYUgMavJ+ZUmY3MN2W9L
	 aCxYBth8ga2JHFJb39sp1Bp6zDBZm2jb49MRtFE4htAX37gSsN3OC7il6k8bIKfM7X
	 wOJu7Cbx1TqwA==
Message-ID: <sashiko-outbox-274852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
References: <cover.1797408126.git.powenkao@google.com>
 <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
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
Date: Thu, 17 Dec 2026 09:04:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: lockless pm_runtime_status_suspended() race in PM
  recovery
--

commit 6a667f6e3590ca40a197f0cc1463e5562a69d654
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Cancel flush recheck in PM error recovery

This patch clears b_rpm_dev_flush_capable and cancels
rpm_dev_flush_recheck_work in ufshcd_recover_pm_error() when the UFS
device W-LUN is not runtime-suspended.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 50476ef31160e..ea5454b2eaf6d 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6954,6 +6954,13 @@ static void ufshcd_recover_pm_error(struct ufs_hba=
 *hba)
>  		resume_sdev_queues =3D true;
>  	}
> =20
> +	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
> +		if (hba->dev_info.b_rpm_dev_flush_capable) {
> +			hba->dev_info.b_rpm_dev_flush_capable =3D false;
> +			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
> +		}
> +	}
> +

[Severity: Medium]
Can this lockless pm_runtime_status_suspended() check race with a
concurrent W-LUN runtime resume on b_rpm_dev_flush_capable?

pm_runtime_status_suspended() reads dev->power.runtime_status without
dev->power.lock, and its negation also matches RPM_RESUMING.  If the
W-LUN is RPM_SUSPENDED with b_rpm_dev_flush_capable set and only hba->dev
had a runtime_error, activating hba->dev unblocks W-LUN runtime resume:

CPU0                                CPU1
ufshcd_recover_pm_error()
  pm_runtime_set_active(hba->dev)
                                    rpm_resume(wlun)
                                      __update_runtime_status(RPM_RESUMING)
                                      __ufshcd_wl_resume()
  !pm_runtime_status_suspended()
  b_rpm_dev_flush_capable =3D false   <-- data race with __ufshcd_wl_resume=
()
  cancel_delayed_work(...)
                                      /* fails, returns error */
                                      __update_runtime_status(RPM_SUSPENDED)

Because ufshcd_wl_runtime_resume() does not hold hba->host_sem, this
races with __ufshcd_wl_resume() on b_rpm_dev_flush_capable.  If that
resume fails and reverts the W-LUN to RPM_SUSPENDED, the recheck work is
already cancelled while the device stays active, draining VCC until I/O.

Later in this series, commit "scsi: ufs: core: Fix PM recovery after
failed runtime resume" disables W-LUN runtime PM during error handling,
but that patch targets v7.3+ while this one carries Cc: stable # v5.10+,
leaving the race unfixed on v5.10 through v7.2 stable trees.

Only clearing the flag and cancelling the work when
pm_runtime_set_active() succeeds on the W-LUN (or checking RPM_ACTIVE
under dev->power.lock) would avoid matching RPM_RESUMING.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408126.gi=
t.powenkao@google.com?part=3D1
