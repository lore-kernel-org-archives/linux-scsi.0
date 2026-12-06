Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549204;
	b=co3ymzZbLAw/P4ELadc3GNv9JAgmKFC8YxSQXmQyQ+JXfjY9siNqIEtCb03aq1NeWPoI
	 jKxokz74VK5NxWG1B6ZyAx7ndXDUS/ztvexsEUFRpCn4Ll2j0PXFaWTNNLdGuMdoW2Kdu
	 o80mIKDGJGpk4p7uIDXD+Zeh2NF4SQpq/46gQihm0s57vRhBi/20Wrl5KoUquql6aQSlj
	 5VGn8cZsBoHsom+DNY3/2MQ/rvjZI1GiQ2BnZ29ibXjdM2UfGbynw4IVgjNKfPQZTrILQ
	 ei2pz8CYwz5N/NS8cAgIHYMSLNUoqioguNen/myeByR9R+2byoiYdtZh1mEeBn8E6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8o3PFHeAPwHtJGm+z/JXnMCIY9XbANVISJ6FkEzS/bI=;
	b=49uiZIJ0Lo96k3mByjUaI1IEkOpMFLRiZ2gxV//+vpOHD6/vecmkjOmKirVQst2CaWN0
	 FUp0Oa1VTlr3CeJBYXZud6+fJlWwkG0fiI8B03+Sfy0yljLyEUtchLmwbkWgLL0QgLiLd
	 NqrKJfvYuLIwuqIUJEiLM6R4/IB87H5//Lncja/figa6ziGZWI4blBLSVe5+4Ci2dm0nF
	 P2kuZ6d24ULLI714ZBnydyWv7TTK7YmApEVGJwJDSzcWkIOG3sO82VJXclA7jh0E80QaY
	 xoRf8mV0z/DC4CStbsjg6egkDp770QP43AcApdrQJcL9NV8EJ7h3Mb/f+VZrslCmYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXQekU2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD41606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 09:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXQekU2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EA71F0092B;
	Sun,  6 Dec 2026 09:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796549204;
	bh=8o3PFHeAPwHtJGm+z/JXnMCIY9XbANVISJ6FkEzS/bI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OXQekU2QQopkMdkDevjbd9Wrj/Nbb6biSjoe/wvEqwBeYU0Bj4Ps80WrSFdLzz+OX
	 ZFnolQ26UwZ4NxhWbXh0U3RhHCaBC00kgZNxNce0QMvh7RabCT/6fkveEj0tT9VJN/
	 698/4JzYYjhxO52c9ZAZ1jvT8A0XqbOFBHsH2buvcZWZphQHgXYeZSXsaaJXSFxNY4
	 WF8hISlHsmO3qPMyUFqTGff//2mY/85cv9GyZWQ2v6398nnH5SLpxAo1DITTUosglo
	 WSieGKsRTeVkf/5WMtdWPadzDUpdYGdpkedlnROUTm8ZFhIvH3uW0zaSW1xqJELOQN
	 fh1sJZk12OzeQ==
Message-ID: <sashiko-outbox-252310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: lpfc: drop orphaned continuation IOCB in
 lpfc_sli_process_unsol_iocb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261206090313.10315-1-zihengw03@163.com>
References: <20261205074457.84293-1-zihengw03@163.com>
 <20261206090313.10315-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 09:26:43 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: lpfc: type confusion in lpfc_sli_free_unsol_iocb_bufs()
  on tagged bufs
- [Medium] scsi: lpfc: missing ring replenishment in
  lpfc_sli_free_unsol_iocb_bufs()
--

commit 14615dddc18b9feaae330ef77c3532530880374a
Author: Ziheng Wei <zihengw03@163.com>

scsi: lpfc: drop orphaned continuation IOCB in lpfc_sli_process_unsol_iocb()

This commit avoids a type-confused list_del_init() on
pring->iocb_continue_saveq when an orphaned continuation IOCB is not found =
in
lpfc_sli_process_unsol_iocb().  For non-intermediate orphans it frees the
retrieved receive buffers via a new lpfc_sli_free_unsol_iocb_bufs() helper
and returns 1.

> diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
> index 9173263c87f93..b22ab26e621c7 100644
> --- a/drivers/scsi/lpfc/lpfc_sli.c
> +++ b/drivers/scsi/lpfc/lpfc_sli.c
> @@ -3417,6 +3417,35 @@ lpfc_sli_prep_unsol_wqe(struct lpfc_hba *phba,
>  	}
>  }
> =20
> +static void
> +lpfc_sli_free_unsol_iocb_bufs(struct lpfc_hba *phba, struct lpfc_iocbq *=
saveq)
> +{
> +	struct lpfc_iocbq *iocbq;
> +
> +	if (saveq->iocb.ulpBdeCount !=3D 0 ||
> +	    !(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED)) {
> +		lpfc_in_buf_free(phba, saveq->cmd_dmabuf);
> +		saveq->cmd_dmabuf =3D NULL;
> +	}
> +	if (saveq->iocb.ulpBdeCount =3D=3D 2) {
> +		lpfc_in_buf_free(phba, saveq->bpl_dmabuf);
> +		saveq->bpl_dmabuf =3D NULL;
> +	}

[Severity: High]
Can passing cmd_dmabuf and bpl_dmabuf directly to lpfc_in_buf_free() cause
type confusion on QUE_BUFTAG_BIT diagnostic buffers?

In HBQ mode, lpfc_sli_get_buff() returns a struct lpfc_dmabuf at offset 0 of
struct lpfc_dmabufext for buffers posted by lpfcdiag_sli3_loop_post_rxbufs(=
).
lpfc_in_buf_free() applies container_of(mp, struct hbq_dmabuf, dbuf),
underflowing the object and passing a bogus tag to lpfc_sli_free_hbq().

lpfc_sli_free_hbq() then indexes phba->hbqs[] out of bounds with tag >> 16
and invokes hbq_free_buffer.  In non-HBQ mode, passing a loopback
struct lpfc_dmabufext to lpfc_in_buf_free() frees a dma_alloc_coherent()
buffer into phba->lpfc_mbuf_pool instead of using diag_cmd_data_free().

> +	if (!(phba->sli3_options & LPFC_SLI3_HBQ_ENABLED))
> +		return;

[Severity: Medium]
Does returning here in non-HBQ mode permanently deplete posted receive
buffers on pring?

Earlier in lpfc_sli_process_unsol_iocb(), lpfc_sli_ringpostbuf_get() dequeu=
es
1 or 2 buffers from pring->postbufq.  In non-HBQ mode, lpfc_in_buf_free()
only frees the buffer without reposting a replacement, unlike HBQ mode where
lpfc_sli_free_hbq() recycles it to firmware.

Other non-HBQ handlers such as lpfc_ct_unsol_event() replenish the ring with
lpfc_sli3_post_buffer() after freeing consumed buffers.  Without
replenishment, repeated dropped orphans will starve unsolicited receives on
the ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206090313.1031=
5-1-zihengw03@163.com?part=3D1
