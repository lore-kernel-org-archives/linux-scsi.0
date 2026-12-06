Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559119;
	b=sLbEDDpfgejookOlJWae/tlavG/2uhtep+43H2zcCCybCfG6FC5vs9oqKIG2U0FJSPLE
	 YVcxc8urwwu2kcxjYd6z74/9dyHCJBbzOHvTQXbtlBdKHfIFhe101/tlEF8xqBPY4PENE
	 ClL8bxRPOeeEDapx6Lh+PSIDl7g1faHye4qAfqoQzb7+DTjT2cbXe84Of20qDWSEC873F
	 JnJ7idZ5vF3mTfnO9JkoAYRLMq8LpH7e3kt0ov8YmUGQE4GsKuhbh32MaO37FktwIcVxL
	 /o6BAUS+JN4oMno79kLvWBvgBzm8VGD74pLOYgWU9vGX6/58iS5KQ+cXTaSO3wDc3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=067wZbrK4rio3WiQMBcJvRehSEWLoOR4p4mVlc7R0fs=;
	b=FDbNkfI5HuOl72ihRxUKw0O5Br1dGicjJILYxNgXBPNHP/Xt5n1qQoR9CsswDl4ij+J+
	 ZgUVwbo1hZ9o/hyI6HT9Ac+tnDyXossBAKB8/NwSrnMUfljhKiKambDWcT5+9CnJoFWCS
	 jcprq2oD/xqxd1uCFEavNGu/BdRaJmEjzq8WtV0rn/NNAKd5AjuF/TKwsHdtFpoQ29EWt
	 fjHreAOiSMB8bHLy6tRDGp9iKIhprgp405Q9eQZI5Ax/CKxbNFXy0u/jfHdY2p7588jm/
	 TSSexy3iy/B0+N9mkM0aOfQlUu1K2CNfOe70lZ6p1lJ3cXiZOGDLhXFlveD9K5jaaqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TID2h7kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA03606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 12:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TID2h7kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDCA1F0092B;
	Sun,  6 Dec 2026 12:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559118;
	bh=067wZbrK4rio3WiQMBcJvRehSEWLoOR4p4mVlc7R0fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TID2h7kxFmUon9WbUN/Ia3DVbrkjy+mtFlW/yAQslzaJjfDZiBXWwmS00mUmwOaJz
	 qaJwS1/CfL2Haw+nS093NTj0WcvlCTv+K4yZeKMmu+oDwkGXuz/eSG97bvU5l5ZJH0
	 55RD/nMraFTY4HM7uoZiNUkyH6LOdXg8ZfwCV+8uBG0+k7W9bN0gAd7G+eKVc128ma
	 6iOLrfHq3dnIfnHHYiwCMslkvkfSF61DZdMy9khlKzPDV2Z6uyCoa94VQ8N9eTY1JR
	 edUWjbawtkyzDHrwtuR9+wwlKaNtBLMKsSaCFreUJ45Nw+y7Ocr33jbFes4DZcKwlx
	 41DCLJwwSrllA==
Message-ID: <sashiko-outbox-252406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] scsi: lpfc: drop orphaned continuation IOCB in
 lpfc_sli_process_unsol_iocb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261206115252.49257-1-zihengw03@163.com>
References: <20261206090313.10315-1-zihengw03@163.com>
 <20261206115252.49257-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:11:58 +0000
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
- [Medium] scsi: lpfc: UAF reading mp->buffer_tag in
  lpfc_sli_free_unsol_buf()
--

commit 9a689fc403333036e0bd5101f2f7ce1feef06b46
Author: Ziheng Wei <zihengw03@163.com>

scsi: lpfc: drop orphaned continuation IOCB in lpfc_sli_process_unsol_iocb()

This commit drops orphaned CMD_IOCB_RCV_CONT64_CX continuation IOCBs in
lpfc_sli_process_unsol_iocb() by freeing their receive buffers (checking
QUE_BUFTAG_BIT for diagnostic loopback buffers) and returning 1 instead of
dereferencing the list-head iterator.

> diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
> index 9173263c87f93..10eb72dc17f79 100644
> --- a/drivers/scsi/lpfc/lpfc_sli.c
> +++ b/drivers/scsi/lpfc/lpfc_sli.c
> @@ -3417,6 +3417,56 @@ lpfc_sli_prep_unsol_wqe(struct lpfc_hba *phba,
>  	}
>  }
> =20
> +static int
> +lpfc_sli_free_unsol_buf(struct lpfc_hba *phba, struct lpfc_dmabuf *mp)
> +{
> +	if (!mp)
> +		return 0;
> +
> +	if (mp->buffer_tag & QUE_BUFTAG_BIT) {
> +		lpfc_bsg_diag_buf_free(phba, mp);
> +		return 0;
> +	}
> +
> +	lpfc_in_buf_free(phba, mp);
> +	return !(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED);
> +}

[Severity: Medium]
Can dereferencing mp->buffer_tag here race with lpfc_sli_hbqbuf_free_all()
and cause a use-after-free in SLI-3 HBQ mode?

In HBQ mode, lpfc_sli_process_unsol_iocb() resolves normal receive buffers
via lpfc_sli_get_buff() -> lpfc_sli_hbqbuf_find(), which drops phba->hbalock
without unlinking or pinning the hbq_dmabuf.  A concurrent host reset runs
outside phba->worker_thread without stopping it and frees all HBQ buffers:

CPU0 (worker_thread)                CPU1 (SCSI EH)
lpfc_sli_process_unsol_iocb()
  lpfc_sli_get_buff()
    lpfc_sli_hbqbuf_find()
      lock(&phba->hbalock)
      /* returns hbq_buf, unpinned */
      unlock(&phba->hbalock)
                                    lpfc_host_reset_handler()
                                      ...
                                      lpfc_sli_hbqbuf_free_all()
                                        lock(&phba->hbalock)
                                        list_del(&hbq_buf->dbuf.list)
                                        hbq_free_buffer(phba, hbq_buf)
                                        phba->hbq_in_use =3D 0
                                        unlock(&phba->hbalock)
  lpfc_sli_free_unsol_iocb_bufs()
    lpfc_sli_free_unsol_buf()
      mp->buffer_tag & QUE_BUFTAG_BIT  <-- use-after-free

lpfc_in_buf_free() guards against this by taking phba->hbalock and checking
phba->hbq_in_use before touching mp.  If the freed object is reallocated
with QUE_BUFTAG_BIT set at buffer_tag, reading mp->buffer_tag first also
runs lpfc_bsg_diag_buf_free() on it, causing a double kfree().

In HBQ mode, the IOCB tag words (ulpWord[3] and sli3Words[7]) already carry
QUE_BUFTAG_BIT, so checking the IOCB tag instead of mp->buffer_tag would
avoid dereferencing mp before lpfc_in_buf_free() validates phba->hbq_in_use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206115252.4925=
7-1-zihengw03@163.com?part=3D1
