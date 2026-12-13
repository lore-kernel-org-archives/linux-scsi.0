Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204394;
	b=XRDvkYzg66sdBGWZc0SS4FuAGbKENYR+LfX8GPDVrp7g08RNvXJq0swXeiCw2PATX3hI
	 KFJgqFCAIT+yPBgCXFYBHzjgFIvno9ggh21qt848qdxxLkSZKdO/5YMgT5aKFJm+L3tvi
	 8blmZrddksjj557Ure1ePYT+UESlKXcDXJIc2UITR25wBum1NAD2Qar/MlC+Qf5MIOv17
	 aVryio1OyL/njkrksrRo8K28Wn4QUzU7Q411c6oOEf2ut1uR4+dGc8qoOmIAcWFmVQZ5p
	 VwtTt3N6+PClVp2NE1rrSCiXPuktvj9AseawxD6tQCOViuTCPLBbSwMOA0Qn2oKSnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pK6NQ/xLOucoXN35J9lTrA9QybifohTixWiezfH3a1c=;
	b=A7n1szqaPb+Q7KgSaYsL1+Mgkek9X1RMOY5vVX6fY+rsnC/rSBeSd9jfJPrDBIAo65hm
	 4ahvJwCQbb7904IAD8Oha/yW7D6a4IC4NWKFAZFPAe1NRlN+XHGjWZwieM3LOPXnx6Zq9
	 Ltw33lAbtk/UmMrftTYnXGSbT9QyfS9hK6+RrIljLg2MFrsfms/doXFOuHihe2WYTMJaT
	 YEpLsAcBIQ20U8g71hptMIiHZKPrCnwqhQs4otQRuGNcDN7hMg7RQ7kitkEbJyZXI/jLD
	 AV/SdRNScBasVOYagp/UvtFv4lPinTxblaRNBp+Ijp4s5LlwSNFMB3boNFvzIBoEjfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXWxtqgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0A6606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXWxtqgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88E71F01562;
	Sun, 13 Dec 2026 23:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204393;
	bh=pK6NQ/xLOucoXN35J9lTrA9QybifohTixWiezfH3a1c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZXWxtqgo9z5ArIYETdSVuSaebHJ60NWzD4k9aSMlN6VOZ0E0WtapHS7qjK42Rr19B
	 EBJt4oej0UI4N23A/ySAMj+afwvIOKQtrsfAmsmaVLD2yIbmGtXsaHVHq+QJ+5ZDS/
	 nPcDfnDOdkH6UNq7h8dluioXdib8QPwTLsHG/ISpOvkyHJGcAjq+6hdtJP5Zv1m3+O
	 R8w4pHfXRH9BmvfbiADdMf9YzwU3HszLkzTIylvlJyxLkzIb0rBl+sFF/eQir2e/rO
	 BhF9TyS+2InsfqA3Pwsu50MPgSCWoMEShWcJ5i6Fk4Mv8KFUwpJvYo2NhAp42GoLCD
	 R4t2zdUWSYZjQ==
Message-ID: <sashiko-outbox-267444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/16] lpfc: Use the fc_nodes_list_lock in nodelist
 lookup helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-14-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-14-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:26:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] lpfc: UAF in lpfc_els_timeout_handler() via stale
  LPFC_IO_ON_TXCMPLQ
- [Medium] lpfc: IOCB pool ABA race defeats LPFC_IO_ON_TXCMPLQ guard
- [Low] lpfc: missing Fixes trailer for commit 9bb36777d0a2
- [Low] lpfc: inaccurate commit message and undisclosed 0127 log format
  change
- [Low] lpfc: __lpfc_findnode_rpi() left non-static in lpfc_crtn.h
--

commit 89c51e358ef8e079ce613e1da0099c57720e19cb
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Use the fc_nodes_list_lock in nodelist lookup helpers
>
>         This patch corrects fc_nodes_list helper routines acquiring
>         the wrong lock before accessing the list. It also corrects
>         the watchdog routine lpfc_els_timeout_handler unnecessarily
>         calling lpfc_findnode_rpi.

[Severity: Low]
Is the commit message accurate and complete for the changes in
lpfc_els_timeout_handler()?

The removed call was to unlocked __lpfc_findnode_rpi(), not
lpfc_findnode_rpi().  The patch also makes undisclosed behavioral changes in
lpfc_els_timeout_handler(): it changes the "0127 ELS timeout Data:" log
format from 4 to 5 hex fields (shifting ulp_command and iotag, and logging 0
instead of 0xffffffff when piocb->ndlp is NULL), moves that log after
lpfc_sli_issue_abort_iotag(), adds SLI-4 ring_lock re-acquisition and
LPFC_IO_ON_TXCMPLQ skipping in the second loop, moves field snapshotting to
the second loop, and resets els_command per iteration.

> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes the lock mismatch introduced when commit 9bb36777d0a2 ("scsi: lp=
fc:
Protect vport fc_nodes list with an explicit spin lock") converted
vport->fc_nodes to fc_nodes_list_lock but missed lpfc_findnode_did(),
lpfc_findnode_wwpn(), and lpfc_findnode_rpi().  Should this include:

  Fixes: 9bb36777d0a2 ("scsi: lpfc: Protect vport fc_nodes list with an exp=
licit spin lock")

> diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
> index db33bba891b3c..8fa6f4dcc320b 100644
> --- a/drivers/scsi/lpfc/lpfc_els.c
> +++ b/drivers/scsi/lpfc/lpfc_els.c

[ ... ]

> @@ -9526,15 +9517,6 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
>  			continue;
>  		}
> =20
> -		remote_ID =3D 0xffffffff;
> -		if (ulp_command !=3D CMD_GEN_REQUEST64_CR) {
> -			remote_ID =3D did;
> -		} else {
> -			struct lpfc_nodelist *ndlp;
> -			ndlp =3D __lpfc_findnode_rpi(vport, ulp_context);
> -			if (ndlp)
> -				remote_ID =3D ndlp->nlp_DID;
> -		}
>  		list_add_tail(&piocb->dlist, &abort_list);
>  	}

[Severity: Low]
Should __lpfc_findnode_rpi() be made static (or inlined into
lpfc_findnode_rpi()) and its declaration removed from
drivers/scsi/lpfc/lpfc_crtn.h?  Removing this call leaves lpfc_findnode_rpi=
()
in lpfc_hbadisc.c as its only caller, and keeping an unlocked vport->fc_nod=
es
traversal helper globally exported invites future unlocked callers unlike i=
ts
static siblings __lpfc_findnode_did() and __lpfc_find_node().

[ ... ]

> @@ -9542,15 +9524,46 @@ lpfc_els_timeout_handler(struct lpfc_vport *vport)
>  	spin_unlock_irq(&phba->hbalock);
> =20
>  	list_for_each_entry_safe(piocb, tmp_iocb, &abort_list, dlist) {
> -		lpfc_printf_vlog(vport, KERN_ERR, LOG_TRACE_EVENT,
> -			 "0127 ELS timeout Data: x%x x%x x%x "
> -			 "x%x\n", els_command,
> -			 remote_ID, ulp_command, iotag);
> -
>  		spin_lock_irq(&phba->hbalock);
> +		if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +			spin_lock(&pring->ring_lock);
>  		list_del_init(&piocb->dlist);
> +
> +		/* Skip iocbs that completed after the first loop dropped
> +		 * the locks.  Completion clears LPFC_IO_ON_TXCMPLQ under
> +		 * ring_lock (SLI4) and the ndlp ref may already be gone.
> +		 */
> +		if (!(piocb->cmd_flag & LPFC_IO_ON_TXCMPLQ)) {
> +			if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +				spin_unlock(&pring->ring_lock);
> +			spin_unlock_irq(&phba->hbalock);
> +			continue;
> +		}
> +
> +		/* Snapshot the log data while the iocb and its ndlp ref are held */
> +		els_command =3D 0;
> +		if (piocb->cmd_dmabuf)
> +			els_command =3D *(uint32_t *)piocb->cmd_dmabuf->virt;
> +		ulp_command =3D get_job_cmnd(phba, piocb);
> +		did =3D 0xffffffff;
> +		if (ulp_command !=3D CMD_GEN_REQUEST64_CR)
> +			did =3D get_job_els_rsp64_did(phba, piocb);
> +		if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +			iotag =3D get_wqe_reqtag(piocb);
> +		else
> +			iotag =3D piocb->iocb.ulpIoTag;
> +		ndlp =3D piocb->ndlp;
> +		ndlp_did =3D ndlp ? ndlp->nlp_DID : 0;

[Severity: High]
Can this dereference freed piocb->cmd_dmabuf and piocb->ndlp when a
cancellation path tears down piocb without clearing LPFC_IO_ON_TXCMPLQ?

CPU0 (lpfc_do_work)               CPU1 (lpfc_vport_delete / eratt)
lpfc_els_timeout_handler()
  list_add_tail(&piocb->dlist,
                &abort_list)
  spin_unlock(&pring->ring_lock)
  spin_unlock_irq(&phba->hbalock)
                                  lpfc_els_flush_cmd()
                                    list_move_tail(&piocb->list,
                                                   &cancel_list)
                                    /* LPFC_IO_ON_TXCMPLQ still set */
                                    lpfc_sli_cancel_iocbs()
                                      piocb->cmd_cmpl()
                                        lpfc_nlp_put(ndlp) /* frees ndlp */
                                        lpfc_els_free_iocb()
                                          lpfc_els_free_data(cmd_dmabuf)
  spin_lock_irq(&phba->hbalock)
  spin_lock(&pring->ring_lock)
  if (!(cmd_flag & LPFC_IO_ON_TXCMPLQ))
    /* false: flag still set */
  *(u32 *)piocb->cmd_dmabuf->virt  <-- use-after-free
  ndlp->nlp_DID                    <-- use-after-free

lpfc_els_flush_cmd() moves piocb to cancel_list without clearing
LPFC_IO_ON_TXCMPLQ (and on SLI-3, lpfc_hba_clean_txcmplq() similarly splices
txcmplq onto completions without clearing it).  lpfc_sli_cancel_iocbs() runs
cmd_cmpl() with no locks held, where lpfc_nlp_put() can free ndlp and
lpfc_els_free_iocb() frees cmd_dmabuf without NULLing elsiocb->cmd_dmabuf;
cmd_flag is not cleared until lpfc_sli_release_iocbq() at the end of teardo=
wn.

Clearing LPFC_IO_ON_TXCMPLQ under the appropriate lock whenever an IOCB is
removed from txcmplq onto a cancel or completions list would close this
window.

> +		/* The abort takes ring_lock itself; only hbalock may be held */
> +		if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +			spin_unlock(&pring->ring_lock);
>  		lpfc_sli_issue_abort_iotag(phba, pring, piocb, NULL);
>  		spin_unlock_irq(&phba->hbalock);

[Severity: Medium]
Can an IOCB pool ABA race defeat the LPFC_IO_ON_TXCMPLQ check and cause this
loop to abort an unrelated live I/O?

CPU0 (lpfc_do_work)               CPU1 (cancel + resubmit)
lpfc_els_timeout_handler()
  list_add_tail(&piocb->dlist,
                &abort_list)
  spin_unlock(&pring->ring_lock)
  spin_unlock_irq(&phba->hbalock)
                                  lpfc_sli_cancel_iocbs()
                                    lpfc_sli_release_iocbq(piocb)
                                      /* dlist untouched; back in pool */
                                  lpfc_nvme_gen_req()
                                    lpfc_sli_get_iocbq() /* same piocb */
                                    lpfc_sli4_issue_wqe()
                                      /* sets LPFC_IO_ON_TXCMPLQ on
                                       * nvmels_wq */
  spin_lock_irq(&phba->hbalock)
  spin_lock(&pring->ring_lock)    /* els_wq ring_lock, not nvmels_wq */
  if (!(cmd_flag & LPFC_IO_ON_TXCMPLQ))
    /* false: recycled piocb */
  lpfc_sli_issue_abort_iotag()     <-- aborts unrelated live I/O

__lpfc_sli_release_iocbq_s4() and __lpfc_sli_release_iocbq_s3() zero fields
starting at wqe/iocb, leaving piocb->dlist linked on abort_list when piocb
returns to phba->lpfc_iocb_list.  If another CPU reallocates and submits th=
at
same piocb before the second loop reacquires the locks, LPFC_IO_ON_TXCMPLQ =
is
set again and loop 2 aborts the new command without verifying ring membersh=
ip,
vport, or timeout state.

When recycled onto a different SLI-4 ring such as nvmels_wq, holding the ELS
pring->ring_lock also does not serialize against nvmels_wq IRQ completion
dropping the ndlp reference, allowing use-after-free when snapshotting
piocb->cmd_dmabuf->virt and piocb->ndlp->nlp_DID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D13
