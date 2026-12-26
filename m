Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273701;
	b=yHARNImc7oefgxT0QFgWTI6WEzQnb6HcAzawuSoSt8+EwRPoMDeCz6EBzDnD3hhM/zV+
	 RvhXEw95KANeB1wBz9ZG+Ywr0W4UQB5vPA09pkgZ/oLdlEbJAxoCm6TlBT9QNiELWn38S
	 eGWU5ivs8xRsd93RRzqezitig6CYO5fv67sCrvh5hNJCilkFfUfBkMHiF7OBOiND1fBWy
	 isCQrhPH5mfxd+KjJDFisGywgqg1mjZd/ZyGswkUwmoAyrYXKICoRxXN3Vne7ltzDzaKm
	 AzVmsDVsH0pnjfQpYTcwxn6AJ56wZ2PgQHn2my3DYDcYvNN+RSTDpYUOGuXdazUunQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FpP/RdW2yisdzZUQ64tRONHSlDxGO6ejEvBIOYzqbdQ=;
	b=JB/G9TLV5f8tZA4fijmwe0xkpmPRxihjww1Ari1daZ7Mz5wtFNnnO9CWxY4bYhKt4IgQ
	 mclKD1ldq8lKlnszP6ep/qErV9dE6W3vi2HSITKV8RCfjIqtf1h+QMe3ra/mq+VlxWttV
	 19cj5Fw0tsegk5eh7xIvTS0woIasI93YeNq76YYF/8m6dYtmUr9onb5GD85GfMHBPK2+d
	 Ea+T2UjS5/259A12lDnyhVZ7i/YDFC85bTzq+ACqcSCVeI6LwQQcl+NHYmoiZNwm9/C9C
	 qlVU8WTFNObujiscpj6zTxLeLar6iAtkosJF3odekXZO0oTzfeQaed515k3+qTBXMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoZzXmpF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C0C606A31A;
	Sat, 26 Dec 2026 08:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoZzXmpF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A37C1F000D9;
	Sat, 26 Dec 2026 08:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273700;
	bh=FpP/RdW2yisdzZUQ64tRONHSlDxGO6ejEvBIOYzqbdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XoZzXmpFZ/YpYV+fRQZJXvEGTtMwfRb+oqQmLwl0O6XJGORjPdzsaKiTjVA2UDlO7
	 EyEA6iz3jSBD/FuBGuNnwFMf01k5vH6SzTngrDQWp0o4eaH1AU3u4opKsaBlesV9IC
	 z1okDpGRol4itw1iUozmAAkAiJh7YYgvFl5f+7vSaflcrwznUhxmsH66ri4XxoiPFj
	 PEPbq+jM2jEDJCYHohNq4/ptxH0n+wxIbeHJi6dSp14aOlPaWKshyd89NCn2BYWVv7
	 oun5/+V3z+2cUzQdsb6GlfdsJYdMsd25zidUj1INSKhPvNJ6MDZA8R5vmDx/1dCqdb
	 Q/Xd6PCf2i++A==
Message-ID: <sashiko-outbox-288744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-7-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-7-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:28:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: local IRQ disable in ufshcd_dispatch_uic_cmd()
  leaves AH8 DME race
--

commit 67cf4788926d605a17082e2ccc9b24f7a823ccee
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME

This commit adds UFSHCD_QUIRK_AH8_BREAKS_DME and extracts the UIC
command register writes in ufshcd_dispatch_uic_cmd() into
ufshcd_write_uic_cmd(), wrapping them in scoped_guard(irqsave) when the
quirk is set.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 0278d1f4de5a1..fdf81a921e005 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c

[ ... ]

> @@ -2612,16 +2626,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, stru=
ct uic_command *uic_cmd)
>  		hba->active_uic_cmd =3D uic_cmd;
>  	}
> =20
> -	/* Write Args */
> -	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
> -	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
> -	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
> -
>  	ufshcd_add_uic_command_trace(hba, uic_cmd, UFS_CMD_SEND);
> =20
> -	/* Write UIC Cmd */
> -	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
> -		      REG_UIC_COMMAND);
> +	if (hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_DME) {
> +		scoped_guard(irqsave)
> +			ufshcd_write_uic_cmd(hba, uic_cmd);
> +	} else {
> +		ufshcd_write_uic_cmd(hba, uic_cmd);
> +	}
>  }

[Severity: Medium]
Does scoped_guard(irqsave) actually prevent Auto-Hibern8 from breaking
the DME command here?

local_irq_save() only masks interrupts on the local CPU; it does not
stop or reset REG_AUTO_HIBERNATE_IDLE_TIMER, nor wait for an in-progress
Auto-Hibern8 transition.

Because __ufshcd_send_uic_cmd() polls ufshcd_ready_for_uic_cmd() and
ufshcd_dispatch_uic_cmd() traces the command with interrupts enabled,
the autonomous timer (configurable down to 1 us via auto_hibern8_store())
can still expire between the argument writes and REG_UIC_COMMAND.

On SMP systems, masking local IRQs after dropping hba->host->host_lock
also leaves concurrent UFS interrupt handlers and MMIO accesses running
on other CPUs.  On affected controllers, this can still break UIC/DME
commands and cause link management or power mode timeouts.

Temporarily disabling Auto-Hibern8 around DME dispatch using
hba->ahit_mutex and hba->ahit_disable_depth would close the hardware
timer race rather than only narrowing the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D7
