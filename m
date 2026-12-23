Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028997;
	b=MdMrPsGJgT+Nxd2n2h7ij9jEXFNRL/W23EGR50wjHiuD30EYvlA3QyY1/z3+0AMwgce3
	 8zgzLLrIxUVzbAUQORrX8vv6TtBmznBQKhv5GUS2yNvCuefzwtvezCjEIJ2hRG2z++OKx
	 VwQrCID0jfK4U6evOByAtf9E+UV3VMBFtqITGKscZgm95t4E9qbRpienHuK8gVpWaRkyJ
	 0h3g+coNQNJ41vOGk34ePu7X2+AKorbHJ7FOzaYiKuMNJY91TdMnDC0J8IGRpiieigITs
	 wt9/tJyD2BxUesXVNsVcvr/3CXGjCt22cDI9z3lqKQuEQFmVBPF2rgln7HSFB0XKn9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xK/bmlC1kgHUQS2etAAjf7+Qpp+F9fMhG8JX9O4sH30=;
	b=l9/WInbgAObWSkkSVT0pvdnYioFSBTiF4y0Qh1AZ43Ragw/7AdWhfkPMHEtNpXdkt3T7
	 oQkq90Sz0EroGJKumCihTLZ0/5QCkRmrKNFQKR9DixaYkySXkPVZ+ZFc+TKG7gu2ps8zF
	 cFkc+rzk7nqypkUlIg2kAJS6GSZe47ZxBLONM5NT9tiZ/Ot5ZW1MPIfvzKNoUjR0TQl4T
	 eQYyhQEVUdDDPbAe0lJ/HNnYA1e9TypN3fJQX4hGSSMlsUq143XQg30LLsVTNQjzx3nDV
	 uD3AbdQG7rtEMlGag6zdtIXtF3OLAReJQH3HzxStWJ74bR9Y9FBzAGNPQLiSbUq0kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh84n9U5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5258606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh84n9U5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B101F000D9;
	Wed, 23 Dec 2026 12:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028997;
	bh=xK/bmlC1kgHUQS2etAAjf7+Qpp+F9fMhG8JX9O4sH30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bh84n9U59SV7f+YE2eGJD1ljtuTGRK5Kpcs8sBW/7bdfgkQDW/Sppg9xiDzk8X3tX
	 0droDTzwncmHBemhVdqxMUHFZbvwVWTHsBtMUJVJHGvSX/LWr8oYrBZkNE5XfoM4c/
	 pRYNWiKeeEDF1zCevbZstISNchy83HJ8//yK8wKVxQQIEfTe0sDKCB91mAWbymNd4Q
	 h9XRMKFWhs3wYwvdAxG2Chgr4WdO5zQyj9U/5JW9JSond7lDGhlD5wlaJRHqYOX6Lr
	 7djitpXFhSqMK9n+yIMp2LfJ2SyA4ysKcNb0dUelEoMayzcJy7rwpqDwn6WkIwTXsx
	 OkMx8wpMow0Zw==
Message-ID: <sashiko-outbox-286090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: lpfc: Free vmid_priority_range when a vport is
 removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179802825210.3373102.13759231852035989493@gmail.com>
References: <179802825210.3373102.13759231852035989493@gmail.com>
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
Date: Wed, 23 Dec 2026 12:29:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: lpfc: UAF freeing vmid_priority_range in
  lpfc_vport_delete()
--

commit 871ae2d37a8201919047130e6f99b55908ea84a1
Author: Alex Guo <alexguo1023@gmail.com>

scsi: lpfc: Free vmid_priority_range when a vport is removed

This commit adds bitmap_free(vport->vmid_priority_range) calls to
destroy_port(), lpfc_pci_remove_one_s3(), lpfc_pci_remove_one_s4(), and
lpfc_vport_delete() to free the VMID priority range bitmap on vport
teardown.

> diff --git a/drivers/scsi/lpfc/lpfc_vport.c b/drivers/scsi/lpfc/lpfc_vpor=
t.c
> index f4eadc1028a9a..0a36ae793ec52 100644
> --- a/drivers/scsi/lpfc/lpfc_vport.c
> +++ b/drivers/scsi/lpfc/lpfc_vport.c
> @@ -777,6 +777,7 @@ lpfc_vport_delete(struct fc_vport *fc_vport)
>  	spin_unlock_irq(&phba->port_list_lock);
>  	lpfc_printf_vlog(vport, KERN_ERR, LOG_VPORT,
>  			 "1828 Vport Deleted.\n");
> +	bitmap_free(vport->vmid_priority_range);
>  	scsi_host_put(shost);
>  	return VPORT_OK;
>  }

[Severity: Medium]
Can this bitmap_free() cause a use-after-free on vport->vmid_priority_range
while an NPIV vport is being deleted?

Unlike the PCI remove paths, lpfc_vport_delete() runs while
phba->worker_thread and HBA interrupts are still active.
lpfc_cmpl_reg_new_vport() copies pport->vmid_flag onto NPIV vports, so an
NPIV vport can also inherit LPFC_VMID_ISSUE_QFPA and issue a QFPA ELS.

lpfc_issue_els_qfpa() attaches the IOCB to phba->pport's Fabric_DID node
rather than vport->fc_nodes, so lpfc_cleanup(vport) does not wait for it.
lpfc_sli_host_down(vport) only submits asynchronous aborts without waiting
for completions to finish:

CPU0 (vport delete)               CPU1 (ELS completion)
lpfc_vport_delete()
  lpfc_cleanup(vport)
  lpfc_sli_host_down(vport)
    lpfc_sli_issue_abort_iotag()
                                  lpfc_sli_process_sol_iocb()
                                    lpfc_cmpl_els_qfpa()
  bitmap_free(vmid_priority_range)
                                      lpfc_init_cs_ctl_bitmap(vport)
                                        bitmap_zero(...)  <-- use-after-free

When lpfc_cmpl_els_qfpa() runs after bitmap_free(),
lpfc_init_cs_ctl_bitmap() and lpfc_vmid_set_cs_ctl_range() write to the
freed 32-byte slab object, risking slab corruption or a crash.

Embedding DECLARE_BITMAP(vmid_priority_range, LPFC_VMID_MAX_PRIORITY_RANGE)
directly in struct lpfc_vport would tie its lifetime to struct Scsi_Host
and avoid both the leak and teardown races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179802825210.337310=
2.13759231852035989493@gmail.com?part=3D1
