Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204341;
	b=TGeNk0g7lPTDYOikQN8THb2VxdKfQSBLxSCl8uf43e31PFKy3bh7z5R9CFYTHjuOzyHK
	 E+k/KsRugRTZ2yi63LVm0GjVJJMEP1INhAqhsUzKU9GPrJ6SuQg6cuuX8Oo7cfearawSZ
	 71x6Bdzc+h8nnii1L+FhPXPW46DOKmnWkpLV0BQHHLpDweZ0UCkGPWFpOkFtot1zvw6A6
	 +LVsCcsuh+B+F2eMIZ8ykbL0mtahrwE5LM29eTBnHJZLrPmmXUV+0RMtxfY1L9Pzc/ULW
	 we6QbJDUePTtKVftW4apBKvA3uLg1KEsudMCrqb7f/DD7FgriqdcTJXSoUKQhu5EepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vX4qCWK6tOk40JXqKEzXiI77ZHJwG11Lyn0QLs/gq7Q=;
	b=lE5dVHapqyYVZEl0l/vkANmc+IZU7Ntmez0aOyUNlBS2KorhoGq7UPRLYShtX4IOpH+6
	 l4pvU9hqFEpCbsYCTBilpVf+cJitAV7+aHXf0IrKSsd4jRDJlkc1n6PI4p4ts/6n9fDj+
	 dlYryWdyBpZ3e+YBK8q1M7rVqb0VjhdydNDIxGiijwmwlnq+aH1tbdkS54YDe/VMViDjG
	 NnDhjseBc99sA9ub9Sf4OEqsxXkoTjg8IO/1O6ukLiKr8Y92GoL+Tlaa4ARvylVPThjMP
	 52VH1lQejT2qIJ4m8lJrtDeaQwgpNoLXSBZusfI2HBGxUYhBob86NGFP9+HurEJjAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5mt9XBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F460606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5mt9XBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36731F01562;
	Sun, 13 Dec 2026 23:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204340;
	bh=vX4qCWK6tOk40JXqKEzXiI77ZHJwG11Lyn0QLs/gq7Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=G5mt9XBUphZCnjUzGa4wU92z3zA2KZGTrwGm00TQRgn6qCGJpkSeaG+gwXXXKqZaU
	 OwZQ9FqfNkJxpHi9ionPAl481WN27pZtoA29Hk+4KlJMX9xi8buypjnt3AVZlr8H8Q
	 3GOVrmnLqLJvCmryEoKp/ZoqGa8hRBNxO5tKwqqweGwAaxLtmpzlYJq+IcU/H/tcfG
	 pQol0BQVnSeaa31qt5/T4wVROxyUiOR4nSBs0Hcq9oAjMmTRIWqm6/z3vQAMrOCFNq
	 lCzwUhDCQVw9kFAnj4gptuaeNE/L5h2Yh7Vwas3/CBlPv2j/XIVaI5GRM7trehtJ4i
	 h8xfUBgN6oNmQ==
Message-ID: <sashiko-outbox-267442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/16] lpfc: Refactor VMID locking and resource cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-12-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-12-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:25:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: lpfc: unlocked premature teardown in
  lpfc_vmid_vport_cleanup()
- [Low] scsi: lpfc: missing Fixes trailers on VMID bug-fix commit
--

commit 01d9b58e1929c2a5c359a702e1e4bbef95a44558
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Refactor VMID locking and resource cleanup
>
>         VMID changes are made to stengthen locking and harden
>         other operations
>         - Use hash_for_each_safe and move hash table cleanup before
>           the kfree calls in lpfc_vmid_vport_cleanup.
>         - Make improvements to vmid_lock usage to close gaps where
>           VMID info was accessed or modified in lpfc_cmpl_ct_cmd_vmid
>           and lpfc_vmid_get_appid.
>         - Set vmp->last_io_time to NULL after per-cpu free to prevent
>           possible memory leakage, UAF or double free.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
Each hunk here fixes a pre-existing bug (use-after-free and per-cpu leak
in lpfc_vmid_vport_cleanup(), unlocked hashtable lookup in
lpfc_cmpl_ct_cmd_vmid(), and post-unlock access plus dangling
last_io_time in lpfc_vmid_get_appid()).  Should this include:

  Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox c=
ommand")
  Fixes: 742b0cf87a8f ("scsi: lpfc: vmid: Implement CT commands for appid")
  Fixes: 33c79741deaf ("scsi: lpfc: vmid: Introduce VMID in I/O path")

[ ... ]

> diff --git a/drivers/scsi/lpfc/lpfc_scsi.c b/drivers/scsi/lpfc/lpfc_scsi.c
> index 3f39cc0650298..0bb9553107db4 100644
> --- a/drivers/scsi/lpfc/lpfc_scsi.c
> +++ b/drivers/scsi/lpfc/lpfc_scsi.c
> @@ -5477,18 +5477,25 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *v=
port)
>  {
>  	u32 bucket;
>  	struct lpfc_vmid *cur;
> +	struct hlist_node *tmp;
> =20
>  	if (vport->port_type =3D=3D LPFC_PHYSICAL_PORT)
>  		timer_delete_sync(&vport->phba->inactive_vmid_poll);
> =20
> +	if (!hash_empty(vport->hash_table)) {
> +		hash_for_each_safe(vport->hash_table, bucket, tmp, cur, hnode) {
> +			if (cur->last_io_time) {
> +				free_percpu(cur->last_io_time);
> +				cur->last_io_time =3D NULL;
> +			}
> +			hash_del(&cur->hnode);
> +		}
> +	}
> +
>  	kfree(vport->qfpa_res);
>  	kfree(vport->vmid_priority.vmid_range);
>  	kfree(vport->vmid);
> =20
> -	if (!hash_empty(vport->hash_table))
> -		hash_for_each(vport->hash_table, bucket, cur, hnode)
> -			hash_del(&cur->hnode);
> -
>  	vport->qfpa_res =3D NULL;
>  	vport->vmid_priority.vmid_range =3D NULL;
>  	vport->vmid =3D NULL;

[Severity: High]
Can this newly added free_percpu(cur->last_io_time) and hash cleanup race
with active VMID users because lpfc_vmid_vport_cleanup() neither holds
vport->vmid_lock nor runs after concurrent callers are quiesced?

In lpfc_pci_remove_one_s4(), lpfc_cleanup() calls
lpfc_vmid_vport_cleanup() before lpfc_nvme_destroy_localport() and
lpfc_sli4_hba_unset() stop the worker thread and abort IOCBs.  Deleting
inactive_vmid_poll does not flush an already-running
lpfc_check_inactive_vmid() on phba->worker_thread (and for NPIV vports in
lpfc_vport_delete(), the timer is not stopped at all):

CPU0 (teardown)                   CPU1 (worker thread)
lpfc_pci_remove_one_s4()          lpfc_check_inactive_vmid()
  lpfc_cleanup()                    lpfc_check_inactive_vmid_one()
    lpfc_vmid_vport_cleanup()         write_lock(&vport->vmid_lock)
      /* no vmid_lock */              ...
      if (cur->last_io_time)
                                      free_percpu(ht->last_io_time)
      free_percpu(cur->last_io_time)  <-- double free
      kfree(vport->vmid)

In-flight ELS/CT completions such as lpfc_cmpl_els_uvem() can also write
through vmid_context->vmp into freed vport->vmid memory before IOCBs are
aborted.  Because vport->max_vmid is left non-zero, concurrent
lpfc_vmid_get_appid() calls before NVMe localport teardown can see
cur_vmid_cnt < max_vmid and dereference NULL vport->vmid.

Taking write_lock(&vport->vmid_lock), clearing vport->max_vmid, and
moving lpfc_vmid_vport_cleanup() after I/O, in-flight IOCBs, and the
worker thread are quiesced would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D11
