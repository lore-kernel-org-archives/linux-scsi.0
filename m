Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274052;
	b=Mj+U284AeUfVPtHn9MLsncvwp/75vwvLUU1ik8OphrWc4x4YNuPlgkzoXt3sKBhaAHhj
	 xbXUGd8e3mmPUq4cyHgnbbGhwweCprBFjlTSuPeKDh6G0AF+m+pCSNhzoImLDPoQ/rOLU
	 bUoY3uj1h97ySDjJjOOdxGlHV7r4R2wUYf9/itsqRQj8XMtjUFZXcB0eAbFNe0bJ52Vs+
	 2R16M+Sa4PRAbJgpexV4OvqdkFKV+qq4UPsXHZdhFSMwKHedrJR1RTsp16sivqkCcwuxS
	 OiymIuxB8EdaX1V9RWVS6MG3RI1o1Ty6VA32pw1DcoX/uQkWvC4j4m4GXmJvp+DPQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZiBrwjwmz8jnG4NJjfhdpiO5M0NM6YB38OK1Y4v7Sm0=;
	b=Vln2mqE7HA6fxvJa7/pjRoCzvedBnfg6IYiNFrqFKKJpdjTZje3mimyCqIbXUkilt8rD
	 van0UQ4hY7HNnkTX1hM7/l/8NzeTe7tvBva0E3u/LhMkkqyR3vpiCtUSoOV6PCeoqbxH2
	 hFbHdSuxAn9aqZHrZjPBIzgfcvrkuVGHWhOPERpQiGkzaCBOS1LMR1gCvLwqBMbIGhSnc
	 a3vRl6XduIQxnl7qzISVHIlJ/i6tlQavKalJvKTpXux8oJtTjzl3lgFwiqIFDt4TWIhcD
	 pgQnu6Yx0hwPURKidna4b0WjNMLuFL46IZIB72PJD1msmkyaQw5cbujfk1THiD6GhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGA+dHKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008DE606A31A;
	Sat, 26 Dec 2026 08:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGA+dHKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580EB1F000D9;
	Sat, 26 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274051;
	bh=ZiBrwjwmz8jnG4NJjfhdpiO5M0NM6YB38OK1Y4v7Sm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hGA+dHKUvno39OmtyPMg+qVTbFVv5YMeV3b+j1qNV3DuvLC2Z9ofCojkyiWXz5igl
	 O8ITe5YRrsBevBNIWl8SYDGfc48rz8VJ2z7on/KQTEVeeFs0KUEHAqg8aRFm5FL3xd
	 0x/bnQZSa07dlpefJiC5Fj1UxTS00a7nou8jD0iVuSKBqLBCDv2FgPdr6zYLjkqjPu
	 Cfch6GAEORLtVXFkr8OeTHAxWCOeZjrr66/a66a761zVGxJWDqmLwMnzNoouNlQOlE
	 xa3dnT+qKxkPXCVO980XoxPS0VGteONXYEpdPb0XEXwTzPBY7rI4GCzcSsd5bolEXt
	 CYR9PBR1D8nmA==
Message-ID: <sashiko-outbox-288753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-8-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-8-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:34:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: stale ahit_skip_restore across reset arms AH8
  early
--

commit 633565462efaecd5c8c05a2de27b487d3c1b3ee6
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT

This commit adds UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT to disable Auto-Hibern8
and wake the link with a DME read while a submission queue is stopped
during MCQ abort handling, serializing AHIT updates with hba->ahit_mutex
and tracking hba->ahit_skip_restore.

> diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
> index 9cc8664baf429..c5269e4a27720 100644
> --- a/drivers/ufs/core/ufs-mcq.c
> +++ b/drivers/ufs/core/ufs-mcq.c

[ ... ]

> @@ -567,6 +571,64 @@ static enum utp_ocs ufshcd_mcq_poll_ocs(struct ufs_h=
ba *hba,
>  	return lrbp->utr_descriptor_ptr->header.ocs;
>  }
> =20
> +static void ufshcd_mcq_ah8_enable(struct ufs_hba *hba)
> +{
> +	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
> +	    !ufshcd_is_auto_hibern8_supported(hba))
> +		return;
> +
> +	guard(mutex)(&hba->ahit_mutex);
> +	if (!--hba->ahit_disable_depth) {
> +		bool skip =3D hba->ahit_skip_restore;
> +
> +		hba->ahit_skip_restore =3D false;
> +		if (!skip && ufshcd_is_link_active(hba))
> +			ufshcd_writel(hba, READ_ONCE(hba->ahit),
> +				      REG_AUTO_HIBERNATE_IDLE_TIMER);
> +	}
> +}

[Severity: Medium]
Can a pre-reset MCQ abort racing with a host reset leave
hba->ahit_skip_restore stale and arm Auto-Hibern8 early during device
reinitialization?

SCSI async abort handling reaches ufshcd_mcq_sq_cleanup() without
holding hba->host_sem, and blk_mq_quiesce_tagset() does not drain
in-flight abort_work.  ufshcd_hba_stop() resets
REG_AUTO_HIBERNATE_IDLE_TIMER to 0 without setting ahit_skip_restore:

CPU0 (abort_work)                   CPU1 (eh_work)
ufshcd_mcq_ah8_disable()
  ahit_disable_depth =3D 1
  ahit_skip_restore =3D false
  writel(0, AHIT)
  ...
                                    ufshcd_host_reset_and_restore()
                                      ufshcd_hba_stop()
                                      ufshcd_hba_enable()
                                      ufshcd_device_init()
                                        ufshcd_set_link_active()
ufshcd_mcq_ah8_enable()
  !--ahit_disable_depth
  writel(hba->ahit, AHIT)  <-- arms AH8 early
                                      ...
                                      ufshcd_probe_hba()
                                        ufshcd_configure_auto_hibern8()

Because ufshcd_device_init() marks the link active before gear switching
and device reinitialization finish, the pre-reset
ufshcd_mcq_ah8_enable() sees ahit_skip_restore =3D=3D false and arms
Auto-Hibern8 early, risking power-mode or reinitialization failures.

There is also a window between ufshcd_hba_stop() and
ufshcd_set_link_off() in ufshcd_hba_execute_hce() where
ufshcd_is_link_active(hba) is still true, letting
ufshcd_mcq_ah8_enable() touch the timer while the controller is stopped.

Setting hba->ahit_skip_restore =3D true under hba->ahit_mutex and marking
the link off before disabling the controller in ufshcd_hba_stop() would
prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D8
