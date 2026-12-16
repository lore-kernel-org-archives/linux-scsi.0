Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443101;
	b=MTpod7eyJfrkGMJmXuf7HoEyBviEcZ5rYJ+suLFdbqyOd1uDhMNtjcV2Lvk4SIiWFNRj
	 ID9SqU1QyQy23ql9O5O3GxU8Vv+otraIkcZEgIP43c5HJO5vvmwYZgPQON1u9IapG+rji
	 +4g2qY+ncpRWGRZPEKgdoJyDeDa6m+AQOtu1We2T7TmDBl1sl8nCq4x59b7L2+6i5Y1vO
	 qtLOo8cangNGUZR68U+8kkArX0g4b1pCWyz0lQPfUSGrGg3tpvHEa/fxuE06fBJojZCao
	 fXDKwUh72E07TbCVt49iRNFPwXkAJz1DLr6vauHSpge2etnpWrop3/vTAqfWBY5chEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XT+okRJyj7vaFu3eBwxw9/iREcVGvqMZ2D90bPN4u8o=;
	b=hlxl7/VKI7VmBXIfScUU/QCcexywuQCKXMPYHWh8gx2wkOuA3OXY0lBHYnzJn1+zl6fA
	 nrEXkxqBDs4eXxGmwqL7cr7qzu1XoWCNc7mngQTM+NHooZmGKDe1eNgAS/cR9IYHF21dB
	 PEcHyq+R37Vzd++9MWUKb3r6RFR0OJz1lD3URDudqxcTbZij6dYRa8BSwQA2Sy0RebqZW
	 SrY6v/7UuXfYOYD/dj0Gsc16x54qkYxqxUfuF9DzXT+RLUWE2W8JEAycO4mSAK5g/JY3G
	 s0s+MAIKULLzUCY1FebL39xvzy+fzAjClz5BvqjePkVlDHqLkGZkQoFknLRHhqUeXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeahpqiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2954606A31D;
	Wed, 16 Dec 2026 17:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeahpqiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F781F00936;
	Wed, 16 Dec 2026 17:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443101;
	bh=XT+okRJyj7vaFu3eBwxw9/iREcVGvqMZ2D90bPN4u8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CeahpqiNbBHhl+trvIgxjIVqyWP10wyDlatTx/TYE6aBy7Y1NfJelQLe8up7P4m2k
	 JLJaQtsYdoTar6oKij7QsUQpxrgSpckI6FrORk3hwWyDCgA2TR4RWRSojvVM1yfUH/
	 8ewqwM6HYjfrVKaCLoj205W874BZMhD9cj2fBulgw2ZL5ZrFTFAsjUyTOaXaBzNbp/
	 Sdk4bEMSYqLqlOdC+f1m5Hy4VjTRrMX64c88mY3lEc8p+XNN7MFK/QG1ebaVQAAHzl
	 oAVI9XCwBOeCGxrcjjz2S1rmEyIv9JuxLTpSLbBSTJZJcw5UzawHTqaj1kg9IjJq8N
	 /pk1OFirzJ/4w==
Message-ID: <sashiko-outbox-273608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] soc: qcom: ice: Add runtime PM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Abel Vesa" <abelvesa@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric
 Biggers" <ebiggers@google.com>, "Martin K. Petersen" <mkp@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>, "Adrian
 Hunter" <adrian.hunter@intel.com>, "Satya Tangirala" <satyat@google.com>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Avri Altman" <avri.altman@sandisk.com>, "Anjana
 Hari" <anjana.hari@oss.qualcomm.com>, "Shazad Hussain" <shazad.hussain@oss.qualcomm.com>, "Ram
 Kumar Dwivedi" <ram.dwivedi@oss.qualcomm.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-7-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
 <20261216-qcom_ice_pm_enable-v4-7-2c5ffbbcb1a0@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 17:45:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soc: qcom: ice: BIST timeout disables standalone clocks while
  RPM_ACTIVE
- [Medium] soc: qcom: ice: unbind race adds DL_FLAG_AUTOREMOVE_CONSUMER
  link and UAFs
- [Low] soc: qcom: ice: commit message contradicts standalone
  resume/suspend code
--

commit 26abf04976fb7fdacb96f88c56d6fa0a0a1449e9
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

soc: qcom: ice: Add runtime PM support

This commit adds runtime PM support to the Qualcomm ICE driver using a
runtime PM device link to gate clocks for standalone ICE instances when
their storage controller suspends, while keeping legacy ICE clock control
storage-managed.

> Use a runtime PM device link to manage the standalone ICE power state
> along with its storage controller. This removes the need for explicit
> ICE suspend and resume calls for standalone instances, while legacy ICE
> continues to use storage-managed clock control.

[Severity: Low]
Does this accurately describe what runtime PM replaces for standalone
instances?

qcom_ice_runtime_resume() only enables clocks, so standalone instances
still require explicit qcom_ice_resume() calls from storage consumers to
run qcom_ice_hwkm_init() and qcom_ice_wait_bist_status().
qcom_ice_suspend() also still runs for standalone instances to clear
ice->hwkm_init_complete, skipping only clock disabling.  Only clock gating
moved to runtime PM, not the full suspend/resume sequence.

> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
> index b1c5bd4fb797e..54ee16e74190f 100644
> --- a/drivers/soc/qcom/ice.c
> +++ b/drivers/soc/qcom/ice.c

[ ... ]

> @@ -334,29 +340,85 @@ int qcom_ice_resume(struct qcom_ice *ice)
>  		clk_disable_unprepare(ice->core_clk);
>  		return err;
>  	}

[ ... ]

> +static int qcom_ice_do_resume(struct qcom_ice *ice)
> +{
> +	int err;
> +
> +	err =3D qcom_ice_enable_clocks(ice);
> +	if (err)
> +		return err;
> +
>  	qcom_ice_hwkm_init(ice);
> =20
>  	err =3D qcom_ice_wait_bist_status(ice);
>  	if (err) {
>  		ice->hwkm_init_complete =3D false;
> -		clk_disable_unprepare(ice->iface_clk);
> -		clk_disable_unprepare(ice->core_clk);
> +		qcom_ice_disable_clocks(ice);
>  	}
> =20
>  	return err;
>  }

[Severity: Medium]
Can a BIST timeout here leave a standalone ICE instance with its clocks
disabled while runtime PM still considers it RPM_ACTIVE?

For standalone instances (!ice->legacy), runtime PM owns the clocks and
qcom_ice_suspend() guards qcom_ice_disable_clocks() with if (ice->legacy),
but qcom_ice_do_resume() disables clocks unconditionally on error.  In
ufs-qcom, ufshcd_err_handling_prepare() holds pm_runtime_get_sync(hba->dev),
ignores the return value of ufshcd_vops_resume() -> ufs_qcom_resume() ->
qcom_ice_resume(), and proceeds to host reset and qcom_ice_enable().

Because qcom-ice remains RPM_ACTIVE, later pm_runtime_get_sync() calls will
not run qcom_ice_runtime_resume(), so qcom_ice_enable() performs unclocked
ICE MMIO register accesses, risking a bus hang or SError.  Should
qcom_ice_disable_clocks() here be guarded with if (ice->legacy) to match
qcom_ice_suspend()?

[ ... ]

> @@ -693,7 +764,9 @@ static struct qcom_ice *of_qcom_ice_get(struct device=
 *dev)
>  			return ice;
>  	}
> =20
> -	link =3D device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER);
> +	link =3D device_link_add(dev, &pdev->dev, DL_FLAG_PM_RUNTIME |
> +			       DL_FLAG_RPM_ACTIVE |
> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
>  	if (!link) {
>  		dev_err(&pdev->dev,
>  			"Failed to create device link to consumer %s\n",

[Severity: Medium]
Can switching to DL_FLAG_AUTOREMOVE_CONSUMER trigger a WARN_ON and leave a
stale device link if qcom-ice unbinds concurrently with a consumer probe?

__device_release_driver() transitions pdev->dev.links.status to
DL_DEV_UNBINDING in device_links_busy() before qcom_ice_remove() acquires
ice_mutex and clears ice_handles:

CPU0 (qcom-ice unbind)          CPU1 (consumer probe)
__device_release_driver()
  device_links_busy() -> false
  links.status =3D DL_DEV_UNBINDING
                                of_qcom_ice_get()
                                  xa_load(&ice_handles, ...) -> ice
                                  device_link_add(...,
                                    DL_FLAG_AUTOREMOVE_CONSUMER | ...)
                                    link->status =3D DL_STATE_SUPPLIER_UNBI=
ND
  qcom_ice_remove()
    xa_store(..., NULL)
  device_unbind_cleanup()
    devres_release_all()
      kfree(ice)
  device_links_driver_cleanup()
    WARN_ON(DL_FLAG_AUTOREMOVE_CONSUMER)  <-- stale link left behind
                                qcom_ice_enable(ice)  <-- use-after-free

In this window, device_link_add() also activates runtime PM on the
unbinding supplier via DL_FLAG_RPM_ACTIVE and succeeds with
DL_STATE_SUPPLIER_UNBIND.  device_links_driver_cleanup() then hits
WARN_ON(device_link_test(link, DL_FLAG_AUTOREMOVE_CONSUMER)) and skips
dropping the link, while the consumer continues probing with a freed
struct qcom_ice pointer and hits WARN_ON(link->status !=3D
DL_STATE_CONSUMER_PROBE) if probe completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-qcom_ice_p=
m_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com?part=3D7
