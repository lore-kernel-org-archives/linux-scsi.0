Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984108;
	b=AlRBGDYBCXtRmUL8Hb1+Q2sMGFMvenUcDWVe3AiqlitTwy7162CJuPxbQWoBWYH94cY9
	 bYvauJN3ea7PsuDhp1D2U55F1og/fD8V2KyKZ90vxNZ2FqnCg6aPY4OAw82VaPIW3JS31
	 guwBf9m9To/TWExVVaA5g5DtfKPZYjHZE6BcHC6tOblI1BvSSn7ykmceHcWN0wUVAbrxD
	 DBI8Viru/USDmGVpUiB/IQVDb12ngYqaqKynf1wFReyXxaOJiV60tDkhzAgl8pzQERjbC
	 HTwa8dgvduJcafvvkEuF/5gn6EkVV0UwvFX/hvTKryV/IAL5PeGnedQscv6NJDf/D/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CkNgSOW16V8MuSVqrYcQnV3Prl+KZtqp2cosZtviiYc=;
	b=JoA2N1FvSO9Y6dqi5EY68mxT81CSexjwmeqwMAnH3HM5rnK+YMeLKJdeGV8M9g0morFx
	 V7KNZwfB/3Ufb9IWexglad/RXBS9QZx4Lp5ig7ISpf2RAac9Jxp4rA2K9eRMs4e8tebZf
	 B5Zg0I/jbT3F6r5LXDiaYTmctsoSuJw/ECSbLenlTj2L+nUgiq+PhxMdtSSottT6RpvO/
	 TPBA6ciEWWimpQhdzybHwq9NzXfJU1/Ah47tYSY+YWlgiOknRhze+XWQ1b50w2gNGSZ7k
	 lMrx60a50ec4Xy+GJDl9P6OhK25LnDWQrLkQQZ5ouQyk2G/UN23JV3kBMGoIA5eV0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nw8HKjbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7DB606A31A;
	Wed, 23 Dec 2026 00:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nw8HKjbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1821F000D9;
	Wed, 23 Dec 2026 00:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984108;
	bh=CkNgSOW16V8MuSVqrYcQnV3Prl+KZtqp2cosZtviiYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nw8HKjbOcsEtwjujgPaqx5s1hpIzfXVuv4BFwlH3msvf5eubr0iziC8VEojx6m0lK
	 saqzylb8ZJOpVfFOjfShCIvw2tqm7CAqYdUt5tVRfCK8K2+uOEb7lxJMcLIiyvPtIh
	 HmRKwonF/5YpOalJsyxXPa6l99CvNzT5cmr0Odms/2a1C1NzFhq3Ss3V5zgJSpwXEM
	 OHrT60eHNi+D7sH8Lq3R3ePc0JAu+k+YGPLJszdC9H6qV1p47vfJW4AZLnXrodvj5v
	 4fmpxm3T2ulOJs5hyCQWOS/cAi7MVEC+we2/JWoBhhGRzGqVjcN+Rob42qrRerys+M
	 CML53ecucEMeg==
Message-ID: <sashiko-outbox-285161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP
 without a data-out buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
 <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
 <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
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
Date: Wed, 23 Dec 2026 00:01:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: target: core: UNMAP direction check bypassed when
  data_length is zero
- [Low] scsi: target: commit message misstates __target_submit() SG
  clearing
--

commit c0a72c6ffed94a0095efeeea20664100a099c4c8
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer

This patch rejects WRITE SAME and non-empty UNMAP commands whose data
direction is not DMA_TO_DEVICE with TCM_INVALID_FIELD_IN_COMMAND_IU.

> sbc_execute_unmap() likewise parses its parameter list from whatever
> buffer the command carries. A data-in buffer normally reaches it zeroed,
> because core clears the first scatterlist entry of non-data commands,
> and an UNMAP sent that way over tcm_loop unmapped nothing. That
> clearing covers only the first entry, though, and pages that a fabric
> passes through (vhost-scsi) can be rewritten by their owner after it, so
> require DMA_TO_DEVICE there too when the parameter list is not empty.

[Severity: Low]
Is the statement about clearing only the first scatterlist entry still
accurate?

Commit 1ecb732b4524 ("scsi: target: Clear all control read scatterlist
entries") changed __target_submit() to zero all cmd->t_data_nents entries
via for_each_sg().  The vhost-scsi shared-page rationale still applies,
so only the first-entry claim needs updating.

> diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_cor=
e_sbc.c
> index ab606d10fce06..65d4752cf6d80 100644
> --- a/drivers/target/target_core_sbc.c
> +++ b/drivers/target/target_core_sbc.c

[ ... ]

> @@ -1200,6 +1212,10 @@ sbc_execute_unmap(struct se_cmd *cmd)
>  		return 0;
>  	}
> =20
> +	/* The parameter list must come from the initiator. */
> +	if (cmd->data_direction !=3D DMA_TO_DEVICE)
> +		return TCM_INVALID_FIELD_IN_COMMAND_IU;
> +
>  	if (cmd->data_length < 8) {
>  		pr_warn("UNMAP parameter list length %u too small\n",
>  			cmd->data_length);

[Severity: Medium]
Can an UNMAP command without a data-out buffer still bypass this check and
complete with SAM_STAT_GOOD?

Because the check runs in sbc_execute_unmap() after the early return on
cmd->data_length =3D=3D 0, an UNMAP with a non-zero CDB parameter list leng=
th
and DMA_NONE skips overflow rejection in target_cmd_size_check(), leaving
cmd->data_length =3D=3D 0 and returning SAM_STAT_GOOD.

Deferring the check until execute time also lets __target_submit() zero
passthrough SGLs for non-empty DMA_FROM_DEVICE UNMAP commands before they
are rejected.

Checking cmd->data_direction at parse time in sbc_parse_cdb() under
case UNMAP would catch these before buffer allocation or execution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5813530f-317e-4164-=
b85d-9e03d36290b3@gmail.com?part=3D2
