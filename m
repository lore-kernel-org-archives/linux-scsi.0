Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628029;
	b=oKtqsp1Wp0vvaqNKI6sHbS8drrRzbOeN2FSyZTiGx8r2GNUKCTAnNej5FA/5wCXVRjyq
	 olaLP9X9Ijf871JYBIah8oFw+iF22JPSU9WIUIk9mNLLkX0u6gQ015aD+m1+UAlO7ZlsH
	 xHoE3bGLoqqclZW9pXWV87bykyWbYIb6bsF4kM42pLnN0JfQam95beYvmz078VqBhrC9C
	 sZOZdxvF5SlpQebTIGgNN62p81Da8YOgqnnoQ2hlF9cD407XO1oJfvVkpB/HSVputmxeN
	 wDjKijvWHJkX3IQMWpNgtl03RAswHw9lvUOehUbVZV1O1dzVQieBW1kSXwOF81Bzpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SGrWdJYAsASjVaPRdULgOrYKW2ZYccKt46LdMKaw8x0=;
	b=L0U6zsu4rdr1MOOheCvAfSIj3nA/G+6Z9T65XGAW4Np1iQKdQq16+1o08+zinpQB9pJk
	 7vw9xXhRpPWodTctdLNk9zAr+dSuDvg4AE3WYa1F26fShp8TZBelOkBF9qsxtT2PAveHL
	 EQCkKonM/19jtrHf1TigXnqni4YK2ZRaIwU/BbCU8Z32/229XixzKOm/FxBOTRzkU72fM
	 dTsUIjQwsB+6G19yoFV13O0keRDzTKpDkckYxkb8SZvUfx3f0HYXHdN+fM79O3wSS8fhc
	 CAXvfgCR4NX9Ac3TEQFDF2kP61UhrsROQaWURRa981T2/UzHE6y+w3Z0OxmVlf979LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRTZYxmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E9606A31F;
	Wed, 30 Dec 2026 10:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRTZYxmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740271F000D9;
	Wed, 30 Dec 2026 10:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628028;
	bh=SGrWdJYAsASjVaPRdULgOrYKW2ZYccKt46LdMKaw8x0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LRTZYxmPLombZMS66QZLP0LRpHDy1ZBsjO0BdaQwRCZZqPY4YZasIOgmudz9nfLfA
	 fqXz+1/ocQe51Yy+2StBVdDQFGuaS7LCVMarv4nHaoXWr0w1fmAPyD318tp3qW890p
	 VEd75kCudVTDANesOl3Yp3m8CDSZcNLxx54YSiilAxvgsVgwp7tSenj0F2SybNOd04
	 JH/VFxe5GH0hKlGbGT8sbOewSmLEyu8HmcdBbvcRnshsn8qPH218shIIAvoE3gCd6U
	 tM7s3qR3d6t+j9mqCi7EAMkPsn+kyfYuUEOziWKjii+x0UytYU5zddXA0pgXDfXKdN
	 AsO408BtvNLCQ==
Message-ID: <sashiko-outbox-292719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_DME
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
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
Date: Wed, 30 Dec 2026 10:53:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: local IRQ disable in ufshcd_dispatch_uic_cmd()
  leaves AH8 DME race
--

commit 515c95dc951234a1776d23871b347e4bef07287e
Author: Bart Van Assche <bvanassche@google.com>

scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME

This commit adds UFSHCD_QUIRK_AH8_BREAKS_DME and extracts the UIC
command register writes in ufshcd_dispatch_uic_cmd() into
ufshcd_write_uic_cmd(), wrapping them in scoped_guard(irqsave) when the
quirk is set.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 8a145c14a08ef..cb4c114ae8b05 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c

[ ... ]

> @@ -2609,16 +2624,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, stru=
ct uic_command *uic_cmd)
> =20
>  	hba->active_uic_cmd =3D uic_cmd;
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
Does wrapping ufshcd_write_uic_cmd() in scoped_guard(irqsave) actually
prevent Auto-Hibern8 from breaking the UIC command?

scoped_guard(irqsave) only masks interrupts on the local CPU.  It does
not disable or pause the hardware timer in REG_AUTO_HIBERNATE_IDLE_TIMER,
nor does it synchronize with concurrent UFS IRQ handlers or
ufshcd_auto_hibern8_update() running on other CPUs.

While __ufshcd_send_uic_cmd() polls ufshcd_ready_for_uic_cmd() and
ufshcd_dispatch_uic_cmd() traces the command, the hardware timer keeps
counting down.  It can still expire between the argument writes and
REG_UIC_COMMAND, especially with a short sysfs auto_hibern8_store() timer.

When that happens, the DME command can still fail or time out.  Disabling
Auto-Hibern8 in hardware around the command via hba->ahit_mutex and
hba->ahit_disable_depth would close the race instead of only narrowing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-blazer-ufs=
-v2-0-e7a333deffb9@linaro.org?part=3D7
