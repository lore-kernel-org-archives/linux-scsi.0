Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437089;
	b=DUZSY9o2/nDoPmtNm7BFY2Nv27FizP79Zt0H5jJ5Ru4p7ys3mkTR4qRt/MF92ie2En91
	 WsiNXM4B50W1ji8uUan9e2qVptqqoj2f9xSKgPsWr0pRs+E2jV1ZlV78B8l+pKKsSptKP
	 j/2jCg3xlw+oDACkntBq1TRgOdLRVmxdHsA3N+6IoG6dz3Uay5DyoYTuVkxagel1B4q5B
	 fA57iFZEtnz0U0DC4KrtylT2tgf4w6lseEjmM0sn/fAbk4p/T6sBg/tzNUtg/lHetNjTg
	 wWOvgZcQuQKkMmUAZvOQiFNKcWjGvbod+aLS37NxXc8Rd5kFC7IAZl1Io/YK62YefRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JgPBj+TIj8w9jZR6qixFzvSr9NW14NZOiPydtxeDvec=;
	b=VM/e0/0lMVgYfuam9dCvFYMKVjOEoUTTrnJKLzgSXnyPzNn6YEr6IhN1SwIp5ZLteVmk
	 hi9f0GNdXehWLDsdztgZqoBNv2B7pzAHOpVDun64xqR9OTvd01a39mjXZhuaEZzy69Xis
	 bGobPK/aiWIRLZuqrs7HfoPPbJQJ7aSGS1BM4huPYCya5x3BZKqlCelFLerrjEHtMFAO3
	 ZfAzrlpNGFF3vYa/kSlr0JOFjyI7+7EVK44f/S14djT3PLHY3dJqErp0w8rWlteiazhV7
	 HsVcw2swRzG1sBn0Vxo03NClRu2VwGm44mSeEfsl2iPwzAdgJaZFe4+wECBD7c8ntnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4zQ6dhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A87E606A31D;
	Wed, 16 Dec 2026 16:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4zQ6dhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2581F01566;
	Wed, 16 Dec 2026 16:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437088;
	bh=JgPBj+TIj8w9jZR6qixFzvSr9NW14NZOiPydtxeDvec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4zQ6dhLYDFwnELn7ef8lgoyeA5cFFQaS9ldszVGCbnSrWfGQpihQninGTes8G/uE
	 KWDCA9nTUYuMAds556Kq9OClRHMUrcSAQkfQhyZiDBHVDmiCybX9Iw7v02R6tNXkG/
	 cYpl3oRRTdUI9bc4Z5GIODqu0UO6M9ubdJuKn0sO/rWojXrVT7P3K1jU703NrOPcTl
	 LPmcezcgkQ2rBV9UsLVSMXDv5VhqJhQ/VZc1qm9+nQTeVwBp8suprp1l+fLt6xZk4r
	 IaG5/AFfCbwmW/wSWr3BGpy3ICs9PD/2EwWjga1WNTev1jvJaN1XfhOQOFBuXdy6/s
	 hZ9fheFjlLh5g==
Message-ID: <sashiko-outbox-273405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] scsi: target: sbc: Reject WRITE SAME without a
 data-out buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261216155009.93582-2-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
 <20261216155009.93582-2-sujaltuladhar1231@gmail.com>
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
Date: Wed, 16 Dec 2026 16:04:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: sbc_setup_write_same() checks data_direction
  before NDOB flag
--

commit ea6567585cb00be72aaa456ccacfd15c8b68a33b
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: sbc: Reject WRITE SAME without a data-out buffer

This commit rejects WRITE SAME commands in sbc_setup_write_same() unless
cmd->data_direction is DMA_TO_DEVICE, preventing initiators from bypassing
the read-only LUN check in transport_lookup_cmd_lun().

> diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_cor=
e_sbc.c
> index d50be66d32b95..ec7da901f6422 100644
> --- a/drivers/target/target_core_sbc.c
> +++ b/drivers/target/target_core_sbc.c
> @@ -287,6 +287,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned ch=
ar flags,
>  	unsigned int sectors =3D sbc_get_write_same_sectors(cmd);
>  	sense_reason_t ret;
> =20
> +	/*
> +	 * WRITE SAME always transfers one logical block (NDOB is not
> +	 * supported). Without a data-out buffer the write protection check
> +	 * in transport_lookup_cmd_lun() would not apply to it.
> +	 */
> +	if (cmd->data_direction !=3D DMA_TO_DEVICE)
> +		return TCM_INVALID_FIELD_IN_COMMAND_IU;

[Severity: Medium]
Should this data_direction check come after the NDOB check in
sbc_setup_write_same()?

A compliant WRITE SAME with NDOB=3D1 carries no data-out buffer and arrives
with DMA_NONE.  Checking data_direction first returns
TCM_INVALID_FIELD_IN_COMMAND_IU instead of TCM_INVALID_CDB_FIELD and makes
the existing flags & 0x01 check and warning unreachable for compliant calls.

Moving this check below the flags & 0x01 check preserves
TCM_INVALID_CDB_FIELD for NDOB=3D1 while still rejecting non-DMA_TO_DEVICE
commands before UNMAP or execute_write_same is set up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155009.9358=
2-1-sujaltuladhar1231@gmail.com?part=3D2
