Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984029;
	b=nrYdQqYjkTtU7lM9LTpkzVwAo2WKqfxTLYzUinr7Z8dfFt6JqQnl8KE+8d2dCKYgQ5RL
	 sKFCB2XIY5iSzFUnui4ZDSo/KpcnV8w2P7E5Q8zh8q/0Brmbt5sdeGIfc9EyXHjttoWWE
	 IfIuGQA7vyCraP9cTb6jYOD68jFUbzBq5XCwNYKoB4Ln35UAV2TBDjyoqNlJfb4sjAjq4
	 dDvh0TTWlTSSpac4NDnxVVoCSIoC0M9FHNbWjDL+Tt06Tg7sK8kBrhPpD7FDgcf56W3h1
	 NhW2wfPulQVJqR7/A9hDXBWpKOP0JeRhyNnxFYNhE2zlAALR5ZQP5Nc9jAkLMbwM3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nvezgCqwkq5zjoQkf4yt01QM/IyDceVh04bBd+kU6jI=;
	b=VhiJ8mqoed4AeBJca4Qa3jRJPZFpxaIN1yzlnUItqrtm4fgvHUI2bB06h6XXy/+1dlLL
	 TpNPEHpFfBvOLmj/f98n1rn11UpSVE0/Qra1SQxcC2NAFe2ScUcXGhNWyhwqSmIhQhDTy
	 28kPTi0gT7J6uw8EBuVw9TsFiIhM+tMfTCoAmPeoCKDA7FN0Uf/DH9P/uyebtp9ozOtpb
	 T5fB+TkGpVJvMfPmCAm8uB9kTJSFx8Nvfj1zF0rSTPeyEkHkuJHHP54kQtIigaIvPM4ir
	 n+i0hyesZCeX5K0GyQ4Sm2FRjpGGPY8WN0IJ8cu3gXnKsUjEWahc52R7177MXKhwXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7GOije+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD74606A334;
	Wed, 23 Dec 2026 00:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7GOije+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAC11F000D9;
	Wed, 23 Dec 2026 00:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984029;
	bh=nvezgCqwkq5zjoQkf4yt01QM/IyDceVh04bBd+kU6jI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S7GOije+mbLxLg9umO13pKThnkIjtI7FpKj4yM/3lqy+tcpwW/OU4DkmOCWDFQcmr
	 FswoU6l/onLRMe4RyaeyDO9YKJ9wTUiwdBj3GSmrYjcXoeFLGXhgpscOMFMa4KTwwY
	 okmQciWMkHftme5jnweHhDi4v2S2+m/JCbLfFphr/YG6u7MMOKpQZHjeOSOXd8oY8u
	 G81gYlQqA+I5M2cvpKVkq2hCpabcKfLW3ChHU/uGBkpeKwSzGS6K6VESjdefDmVlZL
	 RqPWT/GafqIkBd/2PSZ4gpM6I3hMooL9s9r0qXgenPg2rPHObVAItdHpK8Gr3NhMr1
	 1Cl6Ec2UnmuKA==
Message-ID: <sashiko-outbox-285160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] scsi: target: core: Only let reads pass a Write
 Exclusive reservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <72d1a948-bd56-4c8a-b727-7f1b618c2c33@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
 <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
 <72d1a948-bd56-4c8a-b727-7f1b618c2c33@gmail.com>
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
Date: Wed, 23 Dec 2026 00:00:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: core_scsi3_pr_seq_non_holder() rejects
  zero-length reads
--

commit ec8a5710d405b8d4e5fc22c414f2b3a230a79b14
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Only let reads pass a Write Exclusive reservation

This commit restricts the data-direction fallback in
core_scsi3_pr_seq_non_holder() under Write Exclusive reservations to
unlisted commands with DMA_FROM_DEVICE for both registered and unregistered
non-holders.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..479d075d42efb 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c

[ ... ]

> @@ -578,18 +543,19 @@ static int core_scsi3_pr_seq_non_holder(struct se_c=
md *cmd, u32 pr_reg_type,
> =20
>  			return 0;
>  		}
> -       } else if (we && registered_nexus) {
> -               /*
> -                * Reads are allowed for Write Exclusive locks
> -                * from all registrants.
> -                */
> -               if (cmd->data_direction =3D=3D DMA_FROM_DEVICE) {
> -                       pr_debug("Allowing READ CDB: 0x%02x for %s"
> -                               " reservation\n", cdb[0],
> -                               core_scsi3_pr_dump_type(pr_reg_type));
> -
> -                       return 0;
> -               }
> +	}
> +	/*
> +	 * Write Exclusive non-holders may read.  Only the commands that the
> +	 * switch above does not decide are judged by data direction, and
> +	 * only DMA_FROM_DEVICE counts as a read: a command without a data
> +	 * transfer, such as WRITE SAME with UNMAP=3D1, ERASE or MOVE MEDIUM,
> +	 * can still change the medium.
> +	 */
> +	if (we && other_cdb && cmd->data_direction =3D=3D DMA_FROM_DEVICE) {
> +		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
> +			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
> +
> +		return 0;
>  	}

[Severity: Medium]
Does this regress zero-length reads (READ_10, READ_12, READ_16) and
zero-length SERVICE_ACTION_IN_16 commands (such as READ CAPACITY(16)) from
unregistered Write Exclusive non-holders?

The switch in core_scsi3_pr_seq_non_holder() allows READ_CAPACITY and
SERVICE_ACTION_IN_12, while those commands fall through to other_cdb =3D 1.
For a zero transfer or allocation length, iscsit_setup_scsi_cmd() clears
ISCSI_FLAG_CMD_READ and sets cmd->data_direction to DMA_NONE.

Previously, unregistered Write Exclusive non-holders were permitted any
command with cmd->data_direction !=3D DMA_TO_DEVICE, so these zero-length
commands completed with good status.  Requiring DMA_FROM_DEVICE now fails
them with a reservation conflict, breaking compliant initiators.

Should READ_10, READ_12, READ_16, and the read-only SERVICE_ACTION_IN_16
service actions be explicitly allowed in the switch rather than relying on
cmd->data_direction?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5813530f-317e-4164-=
b85d-9e03d36290b3@gmail.com?part=3D1
