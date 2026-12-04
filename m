Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373907;
	b=YV/DU1BAWPLrGng1JNrRq+ySFdnQ4hGgcUThJLQYEhb9aM4wAGoZD5KtgJs83ZH23ZX9
	 +I39vmhDFFks6KGlNXVUQ1Lw6s8MfMv+9kcEdznJd32NjNUKLsKspN7VTqB0X2vH234Dg
	 av8mxzs7WXogUxGHrA7zGYpdqBdX7heBWF4++XqxE8uKypbfR64U7C/s6eAxgdXkqEoxL
	 galk8ZXxmuekBhkqME7LkAD9ToNT2WoNKOFs97lZBGdxbPL7Y8DdTM8UoNIuDVgrFUJbK
	 cmsxVXxY2/ZOcn6+XEeiPImwUlSbztrPriE0HHNuNzWy/omONM2y87KqAgshi9X5Fkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Reaxf2YwubFSt/DDSNjZr1B0blcnQ01gBKDnAFWYXgk=;
	b=qyaYf6EVftnQLu0x2axc2JEc4RcifG74ap8eZy4uMBHec76rWnDsi8XoZB7uGldWWUGx
	 kAy1Zq7reDP6b2KAl9v2tdJo9hj3M6/bNOfmCQ2gSL2t1yhKJiUasWJoOvXwwFDz1GTar
	 +sZZ5Cnex0+4vZh9uvmQyc8NXRTxztExZk7ODSCpI9G7uenB49q3jfbESJzO5/P6ZFyTb
	 R3rogq5NIkwWrSQi2VtMejvdQpccWf0T4bu9XSAI8r1GucGsi2IjW+CuJzvtOCzbQMnWb
	 fXCd8K6yA75Aksdj7eltpiq2uIWNiQR0mEy0kBVoupZbDCjjuk3ZO55AWksMZhSGWnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqKeGCqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCF5606A684;
	Fri,  4 Dec 2026 08:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqKeGCqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4211F000CE;
	Fri,  4 Dec 2026 08:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373907;
	bh=Reaxf2YwubFSt/DDSNjZr1B0blcnQ01gBKDnAFWYXgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqKeGCqHcxT5pmU2Bcwj6sZt0e6SVUFVv/N8LsARWmKIrEa8jsjLlJEY5xFiQXpM2
	 no/OJGv7Q5PLZq4wW3wd60iTSFfM9w3fSkHCXFQ1xqQ1iANnUsfJiMoLW7n2g/iuGO
	 +0SYf351rHm0XY36lMc8cNbyFN2ooQXLqgyb5iLnD+XRlvD+B06RaFzBmVEZoFyIFH
	 hKvHUrhIzftUAQ+QqTgvOHYKcC6Yx1D/a8BSGQUascEQLJzLWM75sam8OQG3oQCtzv
	 SEjKXG2TCwsLlsGJLEhi51WCiT/3rkEmjeSxVtahYjf4J8QZXMXaJIxC8vZjXt3EWb
	 86lnXMtxT36FA==
Message-ID: <sashiko-outbox-249427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/14] ufs: core: Add common Hibern8 TX FSM polling
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Larisa Grigore" <larisa.grigore@oss.nxp.com>
Cc: linux-scsi@vger.kernel.org, imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261204-b4-ufs-s32n7-v12-5-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-5-4cf32fc871a0@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:45:06 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ufs: duplicated TX_FSM_STATE read loop in
  ufshcd_dme_check_tx_hibern8()
--

commit 35f7d43025bd68ab336cf438a36fd36afca394df
Author: Larisa Grigore <larisa.grigore@oss.nxp.com>

ufs: core: Add common Hibern8 TX FSM polling helper

This commit factors out the Hibern8 TX_FSM_STATE polling logic into a common
ufshcd_dme_check_tx_hibern8() helper and switches the HiSilicon and Qualcomm
UFS drivers to use it.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index a6817e4bd1f83..9b893e4ada191 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -4494,6 +4494,103 @@ int ufshcd_dme_get_attr(struct ufs_hba *hba, u32 =
attr_sel,

[ ... ]

> +static int ufshcd_tx_lanes_in_hibern8(struct ufs_hba *hba,
> +				      unsigned int num_lanes)
> +{
> +	u32 tx_fsm_val =3D 0;
> +	unsigned int i;
> +	int err;
> +
> +	for (i =3D 0; i < num_lanes; i++) {
> +		err =3D ufshcd_dme_get(hba,
> +				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
> +						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
> +				     &tx_fsm_val);
> +		if (err) {
> +			dev_err(hba->dev,
> +				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
> +				__func__, i, err);
> +			/* A positive value is a UIC result code, not an errno. */
> +			return err > 0 ? -EIO : err;
> +		}
> +
> +		if (tx_fsm_val !=3D UFS_TX_STATE_HIBERN8)
> +			return -EAGAIN;
> +	}
> +
> +	return 0;
> +}

[ ... ]

> +	ret =3D 0;
> +	for (i =3D 0; i < num_lanes; i++) {
> +		err =3D ufshcd_dme_get(hba,
> +				     UIC_ARG_MIB_SEL(TX_FSM_STATE,
> +						     UIC_ARG_MPHY_TX_GEN_SEL_INDEX(i)),
> +				     &state);
> +		if (err) {
> +			dev_err(hba->dev,
> +				"%s: unable to get TX_FSM_STATE for lane %u, err %d\n",
> +				__func__, i, err);
> +			/* A positive value is a UIC result code, not an errno. */
> +			return err > 0 ? -EIO : err;
> +		}
> +		if (state !=3D UFS_TX_STATE_HIBERN8) {
> +			dev_err(hba->dev,
> +				"%s: TX lane %u stuck in TX_FSM_STATE %u\n",
> +				__func__, i, state);
> +			ret =3D -ETIMEDOUT;
> +		}
> +	}

[Severity: Low]
As reported by Bart Van Assche on v1 [1], the per-lane TX_FSM_STATE DME
read, error logging, and positive UIC result to -EIO translation are
duplicated between ufshcd_tx_lanes_in_hibern8() and the timeout path of
ufshcd_dme_check_tx_hibern8().  Could this be shared via a small helper
or a parameter to ufshcd_tx_lanes_in_hibern8() (for example, to log
stuck lanes on timeout)?

[1] https://lore.kernel.org/r/4af1df20-f6e4-4559-9cc0-e4db05597090@acm.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-ufs-s32=
n7-v12-0-4cf32fc871a0@oss.nxp.com?part=3D5
