Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013328;
	b=jUO7cUchhJ4A4KjTHj71Wx+hK5ZTQe9+YYV+eRAWpDIjihL2kwS4+kSSrHuyTM3dzjE8
	 PPjRZPapbL98KhLez0OA11QXGM6zmeogSAD16aKCq7I+l8l9v8c6Z/5MFkkbR+YhXhsHD
	 fqgDSkb4RwN+qTKqDVcOEuXJvd5sskKOjmbFa8MXuG8Hp1oGIg6YZyVQn9uGd6zpHg8uh
	 e4C/TLvb3KhPf6zHP2CXRF2zUASx6Q6GsavWu91tRLAEXqUIvxURRWJMunRYTENlmpwW6
	 7z4ujE1EjhF2J5PYym3Ai5BYF1eCXjnPfJnAYiYxxRa4haSixaZQxYuGWlE0UDPn0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CJUGvYPiZD2DsR/lcZoSUP4JrgAMLd52WJ/dNoVk/SY=;
	b=T5xa/wDsRYqHlwvH+2/7sRDCJ4xKU4uqzmF8ALjXzrnLgcRFBy9pRgWZyLIdW/49B1ot
	 qLOwreV3mZWyg1n1hZJQzEO+gNdrWT6/llGY0Ynh7+KriQ6ddvdd7UzGGJ4A9rNYen3qG
	 kLqEHk9N+5wgkjZA2kdM4jMoH+4Emw69FwKCJzMQrAoZIU5KpOR970+39TDMs3DnRBord
	 MexMa2ImHesQqbh9m5zHNY7C/2s5N3RS5cHT3NjuAkqWy9zp6fMozBvrv3v7hLk1l9RZ9
	 k1T9Ho5yjgfeiZPAhQEVDTZLQZnJ+/UboGKdSXwxHcUdzcpPYaZRzRCBAC5vAhhrpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IID0LOwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F068606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IID0LOwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B991F000DA;
	Wed, 23 Dec 2026 08:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013327;
	bh=CJUGvYPiZD2DsR/lcZoSUP4JrgAMLd52WJ/dNoVk/SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IID0LOwK+HQDR2+5zHHuJmTbQpJNQXoHy5nK3KUfJR2+IPjX0++KMANFQgFGvBciF
	 +LLk6u4TxrfY2bEsrL+dDiXaehUb4KFH92Bis+3Yb2Z2CzIL2sICBpHLQFu3MlaVtp
	 3ItlO4EC3aqN8f/dDJU5h/oyKD/pCbNl0dmhiYMApcARjdw1/5OLu9s2ttsD/3ofg3
	 Cx51jrwSWVuK9XrO9eHQ2X5k0CKHtmtkUO3VNSQ4MV7QkhDHB5MnbQZDweQbQ6BcKD
	 HxtUSbmIEyNOGVOeOeBa0YaVPlUkFe7MsJmBNyQJ66ZfWTJQ7WBelYoeZSoM1bHMkH
	 L1iHTop8y0Ycg==
Message-ID: <sashiko-outbox-285770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: lpfc: Free vmid_priority_range in
 lpfc_vmid_vport_cleanup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801259878.3140591.18386061914640511154@gmail.com>
References: <179801259878.3140591.18386061914640511154@gmail.com>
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
Date: Wed, 23 Dec 2026 08:08:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: lpfc: UAF/NULL deref freeing vmid_priority_range before
  quiescing users
--

commit 533d8918a864c39ea8eaf95b182b6e59f77a78e8
Author: Alex Guo <alexguo1023@gmail.com>

scsi: lpfc: Free vmid_priority_range in lpfc_vmid_vport_cleanup()

This commit frees vport->vmid_priority_range and clears the pointer in
lpfc_vmid_vport_cleanup() to avoid leaking the bitmap on vport teardown.

> diff --git a/drivers/scsi/lpfc/lpfc_scsi.c b/drivers/scsi/lpfc/lpfc_scsi.c
> index 3f39cc0650298..d0f5d771b24c5 100644
> --- a/drivers/scsi/lpfc/lpfc_scsi.c
> +++ b/drivers/scsi/lpfc/lpfc_scsi.c
> @@ -5484,6 +5484,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vpo=
rt)
>  	kfree(vport->qfpa_res);
>  	kfree(vport->vmid_priority.vmid_range);
>  	kfree(vport->vmid);
> +	bitmap_free(vport->vmid_priority_range);
> =20
>  	if (!hash_empty(vport->hash_table))
>  		hash_for_each(vport->hash_table, bucket, cur, hnode)
> @@ -5492,6 +5493,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vpo=
rt)
>  	vport->qfpa_res =3D NULL;
>  	vport->vmid_priority.vmid_range =3D NULL;
>  	vport->vmid =3D NULL;
> +	vport->vmid_priority_range =3D NULL;
>  	vport->cur_vmid_cnt =3D 0;
>  }

[Severity: Medium]
Can freeing vport->vmid_priority_range here cause a use-after-free or
NULL pointer dereference?

Previously, vport->vmid_priority_range was never freed or cleared in
lpfc_vmid_vport_cleanup().  During teardown, lpfc_pci_remove_one_s4()
calls lpfc_cleanup() before flushing phba->wq or stopping
phba->worker_thread in lpfc_sli4_hba_unset().

CPU0                                CPU1 (worker_thread)
lpfc_pci_remove_one_s4()
  lpfc_cleanup(vport)
    lpfc_vmid_vport_cleanup(vport)
      bitmap_free(vmid_priority_range)
                                    lpfc_cmpl_els_qfpa()
                                      lpfc_init_cs_ctl_bitmap(vport)
                                        bitmap_zero(
                                          vport->vmid_priority_range, ...)
                                          <-- use-after-free
      vport->vmid_priority_range =3D NULL
  ...
  flush_workqueue(phba->wq)
  lpfc_sli4_hba_unset()
    kthread_stop(phba->worker_thread)

Unlike qfpa_res and vmid_range, which lpfc_cmpl_els_qfpa() reallocates
when NULL, the cs_ctl bitmap helpers in drivers/scsi/lpfc/lpfc_els.c
dereference vport->vmid_priority_range without a NULL check or
vport->vmid_lock.

Depending on timing relative to the NULL assignment, bitmap_zero()
either corrupts freed slab memory or triggers a NULL pointer
dereference.  Inactive VMID polling in worker_thread and in-flight
NVMe-FC I/O before lpfc_nvme_destroy_localport() can hit the same race.

Deferring bitmap_free() until worker_thread, phba->wq, and NVMe localport
teardown have finished would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801259878.314059=
1.18386061914640511154@gmail.com?part=3D1
