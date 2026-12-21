Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879910;
	b=QaDyRbstgYAZ+zHEJxcRUnBxVkSkS+fhKTMTKQRMYsKTf8N30y/14kPY8JKUGdpXC+h0
	 a3rjpdUyMVxhrvteUHGFEUbmPqDHVWUkdywISqDJZLlBZiSnQ0AlhrfofyTu/jkXu8gU5
	 WhWsGFZh4prwQIwmuggN/rKOSYR8ZYkW7nt5RGf4WcYpoHZdFp85Qi4YF6goOMcBKAmSR
	 8nGFCfjJBI+lH39PJc1xsLlOOteGqGdV4xaESy83HNcs7FxcmuE7DKd6cWMeoZSu3iXBW
	 M1pJHpUlZVFW6j07E8jBqF6HZzd98gYKhgwYE5CNXEKXWz/coTvwDQbXvggwuJkx8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sa1u0xfQghGxL6W8G4hTEJQdRykft2H4yDElqRfqF+k=;
	b=GpnzcZwSXTmwHDNj4ZfyB9yO8y6mSrQtRiFzbzqds/YIiXlQPURau3+W6xuxXZRubpI1
	 rnXnLAxf6YFTIKXCp297pHeembEwVKvI8N+WWjQ0gJo3qkqpTHvlCX6o9OWsZrupGmFjR
	 46QZdafakpf8k8QQqIcaeT11UyQ/m4Vcsov7s5U0PpuswKsk/DDophMkFI/cUmd/mT312
	 IgeOqYA4dXq2CeP1P9hpYPyAeAyqZv0RqGFYHRIWogYY7qGMI/OLftlVGmywCFCnUyeDW
	 W9LU72Wgfz/vbNYmNT86DfF3JMgiCRuKJmGRGzm0kGub7HYphgKQhD0AiEGtSPfs23w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4gkIZ4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857536075436
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 19:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4gkIZ4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E281F00AE7;
	Mon, 21 Dec 2026 19:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879910;
	bh=sa1u0xfQghGxL6W8G4hTEJQdRykft2H4yDElqRfqF+k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W4gkIZ4U3tgx/OQ/lBhg7mgsb73tvw2hGDDPnhzNfWPOMoLYSV6+Yhi3f0E9qUbbN
	 xbx2Sde0G8RRCkpCpRL2saOpEQpsHQvqDXcRXRm7o6GOuee6YAre5sCapFTreAjCEt
	 4liZCfwbrP88S0XJJTa+iTWx/Mj2+uq3xBTRz4jxiMsAO09Oo1vs2hv8Dlrrv84MlI
	 w5zUP8vBpdjenESMW3l7DDqFJ84lGle5cpUBhSpIjIM13whze39Ln8Ganu2KC4IaGy
	 0vwOEXar2ExSvpW4QidKUmJSdM3dAwj5YIEMdTSFgPLAi9kN3cCp5vXpC1GvprbJYb
	 HkJhQK0Xyl9lw==
Message-ID: <sashiko-outbox-282698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] scsi: megaraid_sas: clamp firmware sense length
 before copying to sense_buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-6-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-6-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 19:05:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: megaraid_sas: missing READ_ONCE() on DMA hdr->sense_len in
  clamp
--

commit 6fe61e87048481c706f787cde34c17a8f1de6e7c
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: clamp firmware sense length before copying to sense_buf=
fer

This commit clamps hdr->sense_len to SCSI_SENSE_BUFFERSIZE before copying
sense data into cmd->scmd->sense_buffer in megasas_complete_cmd().

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index f69cd3da84382..96b5329d55db2 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c
> @@ -3690,7 +3690,8 @@ megasas_complete_cmd(struct megasas_instance *insta=
nce, struct megasas_cmd *cmd,
>  				memset(cmd->scmd->sense_buffer, 0,
>  				       SCSI_SENSE_BUFFERSIZE);
>  				memcpy(cmd->scmd->sense_buffer, cmd->sense,
> -				       hdr->sense_len);
> +				       min_t(u8, hdr->sense_len,
> +					     SCSI_SENSE_BUFFERSIZE));

[Severity: Low]
Should hdr->sense_len be read with READ_ONCE() before clamping?

cmd->frame is DMA-coherent memory allocated in megasas_create_frame_pool(),
and min_t() binds hdr->sense_len to a plain non-volatile local.  Without
READ_ONCE(), the compiler is free to reload hdr->sense_len from DMA memory
between the comparison and the memcpy() call.

If a faulty or hostile device modifies hdr->sense_len in that window, the
clamp is bypassed and memcpy() overflows cmd->scmd->sense_buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D5
