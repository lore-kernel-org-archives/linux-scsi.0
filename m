Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341955;
	b=YZfkde4oClVD6W/Uef3EkIqrjiUe3P+FrqV56RQLx9DMk1t9m9Nl48AIP9VG3lQKKs3U
	 KhXhdzoU/AdUCrH05bxFuTbY4AmbtfrNOQV9xjD+1J/nwPh448sYDcxWnfP+Hd8gfVm9i
	 AXGQ5UIPWu3s2WdFy4ff5OtHDMgisw2WHXp/Uo+MODx5iiL0pSjOcUo/OJVJLsGlCBJxg
	 NXZ3K/1t4/p+/mjmoQwYaZyn2TzWXfbxmQHBnm1mj3xm33cHYegACvjImjlgJwNRBYlaN
	 e84+8B97KevVzWCpzQxhgornEWtBKEzgYG2Zrmu+rDOaF9yMNkdju7lieCIcIQhcn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXNcshsYKnNt075x+aGCeg0UOZCwfTEjMgxB3Gdm1sY=;
	b=ZACy4/BaZ/GAP6fmr5bdNXJtLCfuEe/xUYIkOu3rS3Y7AC4/ZXtcCb7adOHWpRS1ZnZU
	 UNRlfMzRsTiOWILrwW5nKJ78XGhI8pY/BCKfMaFKws760iyGLyTjstKaOy7uOCRrnnMQG
	 jXnGNn2G94gyrpMn3Mc/RcC7WLcpfQt5l3kgsSDRIs5qwu1vTDVAl+nW3vIvzSKz40pJ0
	 wLAezv9sT3XLIqUjMrmq4imc4mwyhwXc7ErbM0Uz81qRvdNk/tK1vCrw+et6TuTDrIj3/
	 r5HzNmesSlaJRqxdd+98INXJL+HLfTS+SLhOobEY7dylOd6EQ5H9RY7ig8SeZjfP6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzpU9FbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59519606A31A;
	Sun, 27 Dec 2026 03:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzpU9FbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBE01F000D9;
	Sun, 27 Dec 2026 03:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798341955;
	bh=GXNcshsYKnNt075x+aGCeg0UOZCwfTEjMgxB3Gdm1sY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PzpU9FbVsJwSyVNx08ob803dGspVrZvgXiItcOOpRsdAoC/ooVOQOidERAQSYuvnM
	 v3+CBYkxF6Pjen6s+9A+glmkSrgu15Kj1z6RR1bbAezyQQuIjIgovVQYiW6QsciAq1
	 C0Ctrzf+gG8qNliph690RQgVgHWgLW2kRWYbg/i6efqb4hjPCPU/y38sAaE2W+QcmT
	 M50gdXthYrSam0c+G0t99VzQ0NHPc1kIj5/0IeVk7v9TgE539emlFEyRHa+n1DGkDB
	 mgOby4vkTNmsKDGaJYsS9mgFuPR77RMPj8mHJ7ml2q4wbeLFHvYJoyIc4N36hT4bMT
	 zTnmN5ZMvh7+A==
Message-ID: <sashiko-outbox-289342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ufs: core: reset the device and wait before
 retrying link startup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261227-ufs-link-startup-reset-v1-1-8e5cc57d7483@oss.qualcomm.com>
References: <20261227-ufs-link-startup-reset-v1-1-8e5cc57d7483@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 03:25:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: probe retry device reset underflows PM runtime on
  qcom sa8255p
- [Medium] scsi: ufs: sleep and reset in ufshcd_link_startup() amplifies
  recovery stalls
--

commit ea7ea50dea2a4a9f92bdfa9b91a320c85b3b3c2c
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

scsi: ufs: core: reset the device and wait before retrying link startup

This patch adds a 200 ms delay and a ufshcd_device_reset() call before
re-enabling the host controller on each link-startup retry in
ufshcd_link_startup().

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index ff3a2bc49d86b..176833fbf7ab9 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -5371,6 +5371,8 @@ static int ufshcd_validate_link_params(struct ufs_h=
ba *hba)
>  	return 0;
>  }
> =20
> +#define UFS_LINK_STARTUP_RETRY_DELAY_MS	200
> +
>  /**
>   * ufshcd_link_startup - Initialize unipro link startup
>   * @hba: per adapter instance
> @@ -5410,13 +5412,20 @@ static int ufshcd_link_startup(struct ufs_hba *hb=
a)
>  		/*
>  		 * DME link lost indication is only received when link is up,
>  		 * but we can't be sure if the link is up until link startup
> -		 * succeeds. So reset the local Uni-Pro and try again.
> +		 * succeeds. So reset the device and the local Uni-Pro and try
> +		 * again. A device that is still recovering from a link left
> +		 * active by the bootloader ignores the reset for a while, so
> +		 * spread the retries out.
>  		 */
> -		if (ret && retries && ufshcd_hba_enable(hba)) {
> -			ufshcd_update_evt_hist(hba,
> -					       UFS_EVT_LINK_STARTUP_FAIL,
> -					       (u32)ret);
> -			goto out;
> +		if (ret && retries) {
> +			msleep(UFS_LINK_STARTUP_RETRY_DELAY_MS);
> +			ufshcd_device_reset(hba);
> +			if (ufshcd_hba_enable(hba)) {
> +				ufshcd_update_evt_hist(hba,
> +						       UFS_EVT_LINK_STARTUP_FAIL,
> +						       (u32)ret);
> +				goto out;
> +			}
>  		}
>  	} while (ret && retries--);

[Severity: Medium]
Can calling ufshcd_device_reset() on a link-startup retry during probe
underflow the runtime PM usage count on Qualcomm firmware-managed
controllers (qcom,sa8255p-ufshc)?

During ufshcd_pltfrm_init() -> ufshcd_init(), runtime PM is still
disabled.  ufshcd_init() has already consumed the one-shot is_boot guard
in ufs_qcom_fw_managed_device_reset() and taken a probe reference with
pm_runtime_get_sync() to be released by ufshcd_async_scan().

When a retry calls ufs_qcom_fw_managed_device_reset(),
pm_runtime_put_sync() drops that probe reference and
pm_runtime_resume_and_get() fails with -EACCES, rolling back its own
increment.

Because ufshcd_device_reset() ignores the error, no reset occurs, later
retries or ufshcd_async_scan() underflow usage_count, and a successful
retry leaves hba->dev without autosuspend protection during LUN scanning.

[Severity: Medium]
Should this 200 ms sleep and device reset be scoped to initial probe
rather than running unconditionally in ufshcd_link_startup()?

ufshcd_reset_and_restore() already loops MAX_HOST_RESET_RETRIES (5) times
with its own ufshcd_device_reset().  Nesting three 200 ms sleeps and
inner resets extends failing recovery stalls by 3 seconds (up to 6
seconds with link_startup_again) and 15 redundant device resets.

Because ufshcd_err_handler() runs ufshcd_reset_and_restore() under
hba->host_sem with the SCSI tagset quiesced, and __ufshcd_wl_resume()
invokes it synchronously, this amplifies host-wide I/O and resume stalls
for all UFS controllers.

In addition, non-DeepSleep link-off suspend rollback in
__ufshcd_wl_suspend() calls ufshcd_host_reset_and_restore() without
intending a hardware reset or calling scsi_report_bus_reset(), so a retry
now resets the device without notifying the SCSI mid-layer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-ufs-link-s=
tartup-reset-v1-1-8e5cc57d7483@oss.qualcomm.com?part=3D1
