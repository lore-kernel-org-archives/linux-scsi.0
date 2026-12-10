Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901941;
	b=ZC0kdPQqXYojZqEp0P+Pu1RErGxVxN4oixiMQ6vea5z/Yo+3iUeWx7QHdJ+lCGdCDa7z
	 GBp5kDJq7jRJyc0J2WFUpd1/vWynoKaUuZmtuRzTtoCEa+avWKrBiHEPaV8zrvIum0fPx
	 3MVXFnkNnLwedw+G5XCIUHAUb7DiZfE9DmT+c2Qhuotpj47Mjo3mgPG4iUSl91SmbjdkO
	 v+yo91JhZMOD8gS+m1SqSu9VvVZpfS8ixKD1M9PB0kpPb59tL5G6XJj6dQoqnGrjNhvPk
	 sKHnjz3LE9uk72VUsNrLjXaib/PBKoGRat93QtB6LhT3UWon4WV8tA8qbMppNhXW8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNDy0Mem8DoJ0QnA8jbF0BMj+oLJZFytC9Hwgtsx3wc=;
	b=oZhpG1djN0pdwXxDtigyGMvX9eBx+LKV/VsopaWjQ4uOY2DfTkpCAF3ZxtZufG+9fdq6
	 8Wt6GSZXiYSxh8jIZBe8oTOoCdM7Md1Dx0tsvWGfz1h8ghft498vQm9dUcWey6xyrhnKJ
	 AvwUAYzOBqHw+dvT9a+yCf2amsuekYfsegCB/VjQvoBh6nGWRXscW1eCNGsSYEMmcabhy
	 JF8Pt/P3iaL/vgWwTeTxMZ4x5OBVzwerRqi8+yXEuv2duIQ3KLEhZM8y2ODvkz/7hI1dm
	 yRzwmWeCryCH/aPR+dwLeqIxWj0dJpoBuI5AY6ljvMV3jnoahDjLdagQI/LcncAoqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buF+4gWA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E77606A687;
	Thu, 10 Dec 2026 11:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buF+4gWA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F291F00A06;
	Thu, 10 Dec 2026 11:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901941;
	bh=dNDy0Mem8DoJ0QnA8jbF0BMj+oLJZFytC9Hwgtsx3wc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=buF+4gWAO6UdV6n8HyhzX/MSjZj0cABE1M0GPGi3yVBUbfZQkccHc0IFXdtgmJ1Wf
	 A+fsGQm+9jkCfILseZ5jkFqh8QHwL+NNQKSKIbFcLc0ktmcJLXzZ3lTdVXNBB9hsox
	 0avNf8YDN4gUXCogYDU9AldEgfHw+D8fdKCiqX4nTKATd0O0ytSvpzkjGFuwiaIbv/
	 b1vNnn6OL22RhL2eNB61/k/avU5r3xPLxgjRSK5MThKWFzmS0kC9oaUWfuDekY6Aj0
	 28RXyQc2TCt1/60sJ+uZBKlZxMKhG+761S/YtleTHvQZ37tb5nSHLgXsmMe9/RyCX3
	 tshBhTYLi16JA==
Message-ID: <sashiko-outbox-260905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] scsi: ufs: spacemit: k3: Add UFS Host
 Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yixun Lan" <dlan@kernel.org>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
 <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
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
Date: Thu, 10 Dec 2026 11:25:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: ufs: spacemit: broken timeout recheck in
  ufs_spacemit_check_hibern8()
- [Medium] scsi: ufs: spacemit: zero clk_gating_wait_us passed to
  fsleep() on UFS 2.x
- [Medium] scsi: ufs: spacemit: hardcoded 2-lane poll in
  ufs_spacemit_check_hibern8()
--

commit d14bfe8dfbc68c82afa214578e87263121a9fc57
Author: Yixun Lan <dlan@kernel.org>

scsi: ufs: spacemit: k3: Add UFS Host Controller driver

This commit adds the SpacemiT K3 UFS Host Controller platform driver,
including M-PHY and UniPro v1.61 initialization, power mode negotiation,
device reset, and Hibern8 power management hooks.

> diff --git a/drivers/ufs/host/ufs-spacemit.c b/drivers/ufs/host/ufs-space=
mit.c
> new file mode 100644
> index 0000000000000..3f1dd14388cd9
> --- /dev/null
> +++ b/drivers/ufs/host/ufs-spacemit.c
> @@ -0,0 +1,610 @@

[ ... ]

> +static int ufs_spacemit_get_tx_fsm(struct ufs_hba *hba,
> +				   u32 *tx_fsm_stat0,
> +				   u32 *tx_fsm_stat1)
> +{
> +	u32 attr_sel;
> +	int err;
> +
> +	attr_sel =3D UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
> +				   UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0));
> +
> +	err =3D ufshcd_dme_get(hba, attr_sel, tx_fsm_stat0);
> +	if (err)
> +		return err;
> +
> +	attr_sel =3D UIC_ARG_MIB_SEL(MPHY_TX_FSM_STATE,
> +				   UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1));
> +
> +	return ufshcd_dme_get(hba, attr_sel, tx_fsm_stat1);
> +}

[Severity: Medium]
Can this poll lane 1 on a 1-lane UFS link?

ufs_spacemit_get_tx_fsm() unconditionally reads MPHY_TX_FSM_STATE for
lane 1, and ufs_spacemit_check_hibern8() requires stat1 =3D=3D TX_FSM_HIBER=
N8
without checking hba->pwr_info.lane_tx.  On a 1-lane device (permitted by
ufs-common.yaml via lanes-per-direction =3D <1>), inactive lane 1 does not
enter TX_FSM_HIBERN8, so every Hibern8 entry during runtime autosuspend
or suspend stalls for the full 100 ms timeout and logs errors.  Checking
hba->pwr_info.lane_tx before querying lane 1 would avoid this.

> +static int ufs_spacemit_check_hibern8(struct ufs_hba *hba)
> +{
> +	unsigned long timeout =3D jiffies + msecs_to_jiffies(HBRN8_POLL_TOUT_MS=
);
> +	u32 stat0 =3D 0, stat1 =3D 0;
> +	int err =3D 0;
> +
> +	do {
> +		err =3D ufs_spacemit_get_tx_fsm(hba, &stat0, &stat1);
> +		if (err || (stat0 =3D=3D TX_FSM_HIBERN8 &&
> +			    stat1 =3D=3D TX_FSM_HIBERN8))
> +			break;
> +
> +		usleep_range(100, 200);
> +	} while (time_before(jiffies, timeout));
> +
> +	/*
> +	 * we might have scheduled out for long during polling so
> +	 * check the state again.
> +	 */
> +	if (time_after(jiffies, timeout))
> +		err =3D ufs_spacemit_get_tx_fsm(hba, &stat0, &stat1);

[Severity: Medium]
Can the post-loop timeout check here both miss the exact timeout boundary
and re-run after an early break?

The loop exits when jiffies >=3D timeout, so if it terminates at
jiffies =3D=3D timeout, time_after(jiffies, timeout) is false and the final
ufs_spacemit_get_tx_fsm() re-check is skipped, which can report a spurious
-ETIMEDOUT from stale pre-sleep values.

Conversely, if ufshcd_dme_get() times out inside the loop (a single UIC
command timeout is 500 ms, exceeding HBRN8_POLL_TOUT_MS), the loop breaks
with err !=3D 0 while time_after(jiffies, timeout) is true, issuing a second
pair of ufshcd_dme_get() calls that stalls for another 500 ms and
overwrites err.  Using read_poll_timeout() or guarding the re-check with
time_after_eq() and checking that the loop did not already finish or fail
would fix both.

[ ... ]

> +static void ufs_spacemit_post_hibern8(struct ufs_hba *hba, enum uic_cmd_=
dme cmd)
> +{

[ ... ]

> +	if (cmd =3D=3D UIC_CMD_DME_HIBER_ENTER) {
> +		err =3D ufs_spacemit_check_hibern8(hba);
> +		if (err)
> +			dev_err(hba->dev, "ufs_spacemit_check_hibern8 error\n");
> +
> +		ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
> +
> +		/* Power down M-PHY */
> +		ufshcd_writel(hba, 0x0, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +		fsleep(hba->dev_info.clk_gating_wait_us);
> +
> +		/* Disable reference clock, keep device reset deasserted */
> +		ufshcd_writel(hba, MPHY_DEVICE_HW_RESET,
> +			      UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +	}

[Severity: Medium]
Can fsleep(hba->dev_info.clk_gating_wait_us) execute with a zero delay on
UFS 2.x devices?

ufshcd_get_ref_clk_gating_wait() in drivers/ufs/core/ufshcd.c only
populates hba->dev_info.clk_gating_wait_us when
hba->dev_info.wspecversion >=3D 0x300, leaving it at 0 on UFS 2.0/2.1/2.2
devices.  Calling fsleep(0) runs udelay(0) with no wait before clearing
MPHY_DEVICE_REFCLK_OE, which can violate the device reference clock gating
wait timing and cause Hibern8 exit failures or link errors.  Falling back
to a non-zero delay when clk_gating_wait_us is 0 (as ufs-qcom and
ufs-mediatek do) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-08-k3-ufs-=
support-v11-0-de2596340591@kernel.org?part=3D2
