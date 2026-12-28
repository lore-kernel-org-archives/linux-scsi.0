Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465953;
	b=Vb/4uiQCRDVpoF/I8B42zniDNtxsUL7i5RNcBPDdHwvFlGp7VvXm0JJFHMY1MTFPqL7l
	 POOVbpfCqO7RK+9zzyI3MJAoaOYqRt+lhT9Ljnr6dNGbp4DPOnE/Iv3UcwLQnLf2X/wDZ
	 qldWWsc1usWsgcNN5RrMsgSXhsj+4NNtOSPpsZ8wwaV7PpoDJVZFBwLwa8Epa6fFImB72
	 znlBCivBe8pJqzWq9s3MkblWXyQbVLxlAfR5JF2tDcKRvQickaU/usYb6LRGxQ4DGelOj
	 GPb1rsm5OheXSMNyXRHxXTD+2t4ymBmK0JZBb34IfMKN+R7yHMbCB37f8UU2vZFPTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dcFirKuXgxd29zh+CmOblrQISdBCOKltra51meJohJM=;
	b=g5GTaDuTPzuwZwrdmz6HLJhgKKQ1/Ki5gtI7phjBQn1TCLFDtAoDBFNqdGSJK/dFku1o
	 6CqwhOfIj+zfmfGS7+Mld8WzGZ4wRSTdu55rPZSA1Etta1zkYC9rrOznNb7KUyhZH7ZF2
	 Jf6eh5uL0BqpYKtacO2umrVAwYDG2KbWlTXfnbwPLTjS34gcKusnwTciP7AonfhdrsUsM
	 EiiTFD8nADvRFqFQB2JlPa8avbgPtArZC0yekzR7gy/Gl0kTrvWHIvrJiONC6lzdcCpJr
	 gWlIPd1F3pDl9V5ZU6mVpc22AAzFb1ZHmONxC+RNnLjEd+/+DieuN6h1AbiG+iXa+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Q4gA6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F35606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 13:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Q4gA6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2981F000D9;
	Mon, 28 Dec 2026 13:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465953;
	bh=dcFirKuXgxd29zh+CmOblrQISdBCOKltra51meJohJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5Q4gA6ohU1GgOk7bw+PgD8jfczVKDi1EdjzqaIeOfeRUWimT3qsLU7P0CMuJOBiu
	 Tur1nyb1kIH33whmJ4qlJgyyFfiYXJTkFubNmHyKc3t1LeXak2BvfefdY5NJABhNVI
	 PSKgGCvvBYylwWk88Y13bBXjKkTy7woynpnEXGPGJzsRkFHBXkICkAgki65x+6f3dZ
	 FWcpN57Q8+RIJZ1jAJaVcxv8rWSEIMu0V1N31QrSDioqc4TZLFyul1XcewVWFnbRYu
	 yeqRXPkEG0x2NFoE6u8BDdOiHxY+3IZHtRq3+Udz5l3bhjTNEr8yYpxpTDn4dWMM6C
	 IJNz33NZbOGHQ==
Message-ID: <sashiko-outbox-290499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: mpt3sas: Skip commands and resets on absent HBA
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261228133658.33904-1-zhujia.zj@bytedance.com>
References: <20261228133658.33904-1-zhujia.zj@bytedance.com>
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
Date: Mon, 28 Dec 2026 13:52:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: mpt3sas: mpt3sas_base_make_ioc_ready() misses non-0xF
  absent MMIO
- [Low] scsi: mpt3sas: unmarked concurrent accesses to pci_device_absent
--

commit f5c67c5b2911a3688c580ebd20f806ed67d2095e
Author: Jia Zhu <zhujia.zj@bytedance.com>

scsi: mpt3sas: Skip commands and resets on absent HBA teardown

This commit adds a pci_device_absent flag set when scsih_remove() or
scsih_shutdown() sees !pci_device_is_present(pdev), and uses it to
reject teardown SCSI commands and skip firmware requests, IOC waits,
and controller resets.

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/m=
pt3sas_base.c
> index b33a3e49608dd..3ce85343d1923 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c

[ ... ]

> @@ -8126,6 +8129,9 @@ mpt3sas_base_make_ioc_ready(struct MPT3SAS_ADAPTER =
*ioc, enum reset_type type)
>  		return 0;
> =20
>  	ioc_state =3D mpt3sas_base_get_iocstate(ioc, 0);
> +	if (ioc->pci_device_absent &&
> +	    (ioc_state & MPI2_IOC_STATE_MASK) =3D=3D MPI2_IOC_STATE_MASK)
> +		return -EFAULT;
>  	dhsprintk(ioc,
>  		  ioc_info(ioc, "%s: ioc_state(0x%08x)\n",
>  			   __func__, ioc_state));

[Severity: Medium]
Can mpt3sas_base_make_ioc_ready() still stall or issue a reset when the
absent device does not return 0xFxxxxxxx from Doorbell MMIO?

pci_device_is_present() returns false when pci_dev_is_disconnected() is
set or an empty slot reads 0x00000000 or 0x0000ffff.  Such a Doorbell
read bypasses this check and matches MPI2_IOC_STATE_RESET, stalling for
10 seconds while holding pci_rescan_remove_lock and pci_access_mutex.

Returning -EFAULT on ioc->pci_device_absent before calling
mpt3sas_base_get_iocstate(), as mpt3sas_wait_for_ioc() does, avoids
both the MMIO read on an absent device and the stall or reset
fallthrough.

[ ... ]

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/=
mpt3sas_scsih.c
> index 04255286a2a69..2e47f50c8dd88 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c

[ ... ]

> @@ -12561,6 +12563,7 @@ static void scsih_remove(struct pci_dev *pdev)
>  	ioc->remove_host =3D 1;
> =20
>  	if (!pci_device_is_present(pdev)) {
> +		ioc->pci_device_absent =3D 1;
>  		mpt3sas_base_pause_mq_polling(ioc);
>  		_scsih_flush_running_cmds(ioc);
>  	}

[Severity: Low]
Can this plain write to ioc->pci_device_absent (and the matching write
in scsih_shutdown()) cause a KCSAN data race with concurrent readers?

_scsih_allow_scmd_to_device() on the scsih_qcmd() path,
mpt3sas_wait_for_ioc(), and mpt3sas_base_make_ioc_ready() all read
ioc->pci_device_absent without a lock shared with scsih_remove() or
scsih_shutdown().  Using WRITE_ONCE() and READ_ONCE() avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228133658.3390=
4-1-zhujia.zj@bytedance.com?part=3D1
