Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072731;
	b=XoE9eEGd7P0SE2VZtp9SZCrOYvoFHMiuVWzw9M03C/1AxiD8nu4kitTL6u2FONOaqHr2
	 9yzgLdXco4tYBHK8NNuZjYe4SFmy8KTE2xSZ6QCI+NQzK7MXtODMYmHNkdxQvJ8v4uaw8
	 Y2wv7ZLpNmE2viefu62lMUR1uDEgI0JljOJy9H4R/VKwvabarZuSdIRWDK8BmXGAF0HXw
	 xfyEDhJRPBKXYhD2irOicaz3b/EzQKXcBFhRBee2puYmidLFL2+EcBY2/qKp1qs2u5Uwr
	 6QSmWW83PXqFPlJdactSSW23O0YD+JAtJLXNe8bfqBBPsM+q/ZXRk1ZZTW/pgdqAVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eVtomp1EgJtKGrrF1lFsBrdBuexgHT71H6s8JFA5/2I=;
	b=bN7vXuwLaivefkVGQJdUn41FlxsFTMNLQMFywij6sqfmOCih7UpcxSHI5SKFZGBY0onZ
	 Za4qQ9Om3g43SZStxsRTCXNGwyvzAusXsrz4YGTzV7RSzSZyos4TzxjlaRwqegCplZqUQ
	 6bfE9zSwPMDUSGaLoH4I9CGv1P3f8Ns50IHKlVP8Ad685i2R2hcWt7JfzVBoYNLN1lkWG
	 z8vi+uF4wtRZsPQ6u30nLFNEbkN3Nc6H4Hax8WiUNxCiC8Tu0Ch86CuX+zSFeIt/2Iij1
	 0rKhpA4tS7FDHKOa72Gzb6G4tCrH2auddJZH6N5Lo/cL0Ogbfiv+dRjodwdtcFNunfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCkht+3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04AF606A31A;
	Sat, 12 Dec 2026 10:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCkht+3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F48C1F01562;
	Sat, 12 Dec 2026 10:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072730;
	bh=eVtomp1EgJtKGrrF1lFsBrdBuexgHT71H6s8JFA5/2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KCkht+3wbiTX2IWZcjvp0ek5C6REm39E2sbs9km9rgtCxHKwmHZ0nPqHAWa7dnjtV
	 mqhk91tfTCiDP7VsHjIBt8Ju7o9Yv+Wsgo5DYqRx62MYOykUCXDpP96cXGErIfBaVq
	 rSIgtBpkyVOLHmeMMFnD4e9we8/MZGgC9o5zbuBX3JsLa+cIBBpHPpFzpqJJsbbl3x
	 NizjzR3pVaba6OgZyZ9aD5MZ7vo+29LeR1yrB6FbEzYqhyrAfG6t/EY3vtRrWS4QTy
	 GPWCcTO69OiH9Y+48JFg+Ujy5vChwU3M0rrlIvOhvfGd1gNLf00OFAH6WyYfwQtrgm
	 WOEOm0QqXKP2w==
Message-ID: <sashiko-outbox-265441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: sbc: reject protected WRITE SAME before
 DIF processing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261212103153.13627-1-physicalmtea@gmail.com>
References: <20261212103153.13627-1-physicalmtea@gmail.com>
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
Date: Sat, 12 Dec 2026 10:52:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: sbc: sbc_setup_write_same() leaves
  cmd->data_length mutated
--

commit 159903d83ad8a54ad365e5e1888bc73601dace7f
Author: Jia Jia <physicalmtea@gmail.com>

scsi: target: sbc: reject protected WRITE SAME before DIF processing

This commit rejects WRITE SAME commands with a non-zero cmd->prot_op in
sbc_setup_write_same() before DIF processing or backend execution.

> diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_cor=
e_sbc.c
> index d50be66d32b95..e8b4c17a7994f 100644
> --- a/drivers/target/target_core_sbc.c
> +++ b/drivers/target/target_core_sbc.c
> @@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned ch=
ar flags,
>  	if (ret)
>  		return ret;
> =20
> +	if (cmd->prot_op) {
> +		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n=
");
> +		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
> +	}

[Severity: Medium]
Does this error path leave cmd->data_length mutated by sbc_check_prot()?

When WRPROTECT is set, sbc_check_prot() overwrites cmd->data_length with
sectors * block_size before this check runs.  On TCP iSCSI with Immediate
Data, iscsit_process_scsi_cmd() now sees cmd->sense_reason set and tells
iscsit_get_immediate_data() to drain up to cmd->se_cmd.data_length bytes.

For a single-block WRITE SAME carrying 520 bytes (512 data plus 8 PI),
cmd->data_length shrinks to 512, leaving 8 unread bytes in the TCP stream
and desynchronizing PDU framing.

In addition, iscsit_handle_scsi_cmd() still calls iscsit_allocate_iovecs()
after the CDB parse failure, so an inflated cmd->data_length from a large
sector count drives an oversized contiguous kmalloc.

Restoring cmd->data_length and clearing the mutated protection fields
before returning, or checking protection support without mutating cmd,
would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103153.1362=
7-1-physicalmtea@gmail.com?part=3D1
