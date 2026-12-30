Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635255;
	b=2sDZInEQXztmAh/rEBo1E/19uGrrRZqUipTBxYjIvHh/3hU3+guWeG18JpdwVPFvlfYT
	 ttp+lVzoJUIvNFo7ivBUG26ADTp7ZFFuUsocz1OOrhV4+BeX2WmmJ/I/fXR8LTvFxeMO7
	 KixExje7NKhWWVPImy6j8sT+aqf0Ysg/Ww3HSVhSnBr/NnB7mde320YBSnh64la2VJD6k
	 4TXFCpuF/TbZwsMNAhp9u5twZCFP+ABDxntUSkuYIOtk0ipXcbhPlnSr9h5vukLnmYVEy
	 tvN4FRbUCFoDQWN77ZQvMB1tLSg5vA9kAgz4MsogIA7A0QqeEgTnDZDSqB0g5T1BKRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fxr9ZHmg1ZptAa00UoGQWJDhO3zA/yEzUPzXMYNVaA=;
	b=mbYsfSV+F0t+mnVlDDijjYRI69+Zx1B+1v/fYyD0MlOiE9UYj8FZCo2ObKAYveKkqFi9
	 lrBfgvzp+Cva4zlmLqDLA6HybdpuemHwIPLM5Kue1t0HNBrWLw/CcV7MyxKeXdpQlW1hn
	 uxEXUE5u6b6AZBeHZKYK4NdaTRqaajedVkGIvJBHHfyw7IwjnJgnKWNKX7c58SKj3TWsx
	 IaW1oNTzvDLjxHMtMDUh1q5Oxs1Pt+3JuZyjMg5uYuqcnu5DLULQFc6G0DCds8vnBKHAF
	 zNAB9rlX2DIjxzYwSVhXbtUOebQiKTk76s+A9/NzcYHXmhsOT8t77f3nfSvmRfP1tZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKCDUofF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A701F606A31F;
	Wed, 30 Dec 2026 12:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKCDUofF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64CC51F000D9;
	Wed, 30 Dec 2026 12:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635255;
	bh=4fxr9ZHmg1ZptAa00UoGQWJDhO3zA/yEzUPzXMYNVaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jKCDUofFj5YCeL7f807niu6Nd35fTGd2mMXQ2z1vNCE0hB6oNmroPCDhyfSQ7Z0sR
	 EblDbTK7Z6QHDPiMgdZRZq2Msmu7sVlZJHFwGq0ETHjaqggWHQVHnY14oSCx9hyoA4
	 jZFXeEKoFC0wAkJNgItJnG/NnqcheiRNDQYxdrEt8ynRbSDDlm5MICqUsvR/L1yxSz
	 eP813cK8+j4ABaMGvTGwrWBkmkLI6VFIoAwklrrAK0bScfRFUAndqa2gWRrgk9nRe8
	 LJA45w+T/KpPZ3txPYppO5obO4yTAft/kDzvH2+CsnIS4OyN7IVNC47OV9lhkip7Q8
	 wA4jE2Xt6Ue9w==
Message-ID: <sashiko-outbox-292820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] scsi: ufs: propagate HCE, ICE, and Hibern8 enable
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sirius Crimson" <crimson1984@foxmail.com>
Cc: linux-scsi@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-2-dd133bd72a8e@foxmail.com>
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
 <20261230-ufs-mcq-qcom-fixes-v1-2-dd133bd72a8e@foxmail.com>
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
Date: Wed, 30 Dec 2026 12:54:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: positive UIC errors from ufshcd_hba_enable() break
  runtime PM
- [Low] scsi: ufs: missing Fixes trailers for bug-fix commit
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] scsi: ufs: host: off-by-one tick error in check_hibern8()
  polling logic [1]
--

commit 59b600376a5121f951fd3f3f94be245c5730e4cb
Author: Sirius Crimson <crimson1984@foxmail.com>

> scsi: ufs: propagate HCE, ICE, and Hibern8 enable errors
>
> Host-controller enable and inline crypto engine (ICE) setup paths drop
> failures and leave the controller or ICE in an inconsistent state:
>
> - ufshcd_hba_execute_hce() and ufshcd_hba_enable() discard errors from
>   ufshcd_vops_hce_enable_notify() on both PRE_CHANGE and POST_CHANGE.
> - ufs_qcom_ice_enable() drops qcom_ice_enable() return values, and
>   ufs_qcom_hce_enable_notify() and
>   ufs_qcom_fw_managed_hce_enable_notify() ignore the ICE enable and
>   Hibern8 check results.
> - ufs_qcom_check_hibern8() returns the raw positive TX_FSM_STATE value
>   instead of a negative errno when the link fails to reach Hibern8.
>
> Propagate these errors end to end and return -ETIMEDOUT from
> ufs_qcom_check_hibern8() when TX_FSM_STATE is not TX_FSM_HIBERN8.
>
> Tested on Xiaomi MIX Flip (SM8650, UFS 4.0 with ICE enabled).
>
> Codex was used to assist with drafting the patch and commit message;
> the changes were reviewed and verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This fixes several pre-existing error-handling bugs in HCE, Hibern8, and ICE
setup.  Should this include the corresponding Fixes tags?

  Fixes: 5c0c28a84af9 ("ufs: Allow vendor specific initialization")
  Fixes: 81c0fc51b7a7 ("ufs-qcom: add support for Qualcomm Technologies Inc=
 platforms")
  Fixes: 39bf2d83b54e ("scsi: ufs: Add quirk to enable host controller with=
out hce")
  Fixes: 56541c7c4468 ("scsi: ufs: ufs-qcom: Switch to the new ICE API")
  Fixes: ad44cf1b2845 ("scsi: ufs: ufs-qcom: Add support for firmware-manag=
ed resource abstraction")

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 08cbba9aac97a..105a8bddbb3de 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c

[ ... ]

> @@ -5259,9 +5261,7 @@ static int ufshcd_hba_execute_hce(struct ufs_hba *h=
ba)
>  	/* enable UIC related interrupts */
>  	ufshcd_enable_intr(hba, UFSHCD_UIC_MASK);
> =20
> -	ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
> -
> -	return 0;
> +	return ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
>  }

[Severity: Medium]
Can positive UIC status codes returned here break runtime PM?

hce_enable_notify callbacks such as ufs_qcom_check_hibern8() (when
ufshcd_dme_get() fails) can return positive UIC command result codes
(1..0xFF from ufshcd_wait_for_uic_cmd()).  On runtime resume from
UIC_LINK_OFF_STATE, ufshcd_wl_runtime_resume() -> __ufshcd_wl_resume() ->
ufshcd_reset_and_restore() -> ufshcd_host_reset_and_restore() ->
ufshcd_hba_enable() propagates that positive value straight to rpm_resume().

rpm_resume() reverts ufs_device_wlun to RPM_SUSPENDED on any non-zero retur=
n,
but still runs rpm_idle() and returns the positive value to callers.
rpm_get_suppliers() and pm_runtime_resume_and_get() only treat negative
values as errors, so consumer SCSI LUNs can become RPM_ACTIVE while their
supplier ufs_device_wlun stays suspended and hba->ufshcd_state is
UFSHCD_STATE_ERROR.

Normalizing ret > 0 to -EIO in ufs_qcom_check_hibern8() and at the
ufshcd_hba_enable() or __ufshcd_wl_resume() boundary would prevent positive
hardware status codes from reaching the runtime PM core.

[ ... ]

> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 47fc785612ada..82db9cc4f35b2 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c

[ ... ]

> @@ -445,9 +448,9 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
>  		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
>  				__func__, err);
>  	} else if (tx_fsm_val !=3D TX_FSM_HIBERN8) {
> -		err =3D tx_fsm_val;
> -		dev_err(hba->dev, "%s: invalid TX_FSM_STATE =3D %d\n",
> -				__func__, err);
> +		err =3D -ETIMEDOUT;
> +		dev_err(hba->dev, "%s: invalid TX_FSM_STATE =3D %u\n",
> +			__func__, tx_fsm_val);
>  	}
> =20
>  	return err;

[Severity: High]
This problem wasn't introduced by this patch, but the polling loop earlier
in ufs_qcom_check_hibern8() [1] can overwrite a successful read or
skip the final check on the timeout boundary:

drivers/ufs/host/ufs-qcom.c:ufs_qcom_check_hibern8() {
    ...
		if (err || tx_fsm_val =3D=3D TX_FSM_HIBERN8)
			break;

		/* sleep for max. 200us */
		usleep_range(100, 200);
	} while (time_before(jiffies, timeout));

	/*
	 * we might have scheduled out for long during polling so
	 * check the state again.
	 */
	if (time_after(jiffies, timeout))
		err =3D ufshcd_dme_get(hba,
				UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
					UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),
				&tx_fsm_val);
    ...
}

If the loop observes TX_FSM_HIBERN8 and breaks out, but the thread is
preempted past timeout before the time_after() check, the fallback read runs
anyway and can overwrite the successful state.  Conversely, if the loop
exits when jiffies =3D=3D timeout, neither time_before() nor time_after() h=
olds
and the fallback read is skipped.

Now that ufs_qcom_hce_enable_notify() propagates errors from
ufs_qcom_check_hibern8(), this can abort UFS link startup and leave the
storage device inaccessible.  (ufs_hisi_check_hibern8() has the same
pattern.)

[1] https://sashiko.dev/#/bug/linux-b34c59d4-8a18-41cf-89cc-812c070be72a

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ufs-mcq-qc=
om-fixes-v1-0-dd133bd72a8e@foxmail.com?part=3D2
