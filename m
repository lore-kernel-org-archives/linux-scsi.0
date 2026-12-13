Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204564;
	b=eLvMZqphe6Zoq4wplPGXM/R2LEBs0acMVSV7xzZrkTzHPh2pML44OWcg5hDW/2S3DWPB
	 ycm2oaRzoS5CzUA1RBT1vqDBXPUwympBvk4kd6NkmKu47we7M1yAlmFJEYpyIgjFSCUTI
	 5OKetixnNenUu9o/kKK+FLPi1gfU0hPuUA7BSCE0TXgIZLEENv/SezWEtAjACSFiktSpF
	 TnL/kOqAHxAfCY4R13c+7+6cMCwwQLGXasNARbIH03jXFOHPOFLCqhqjJM3jkkK7W7Py8
	 ZN73lr1WxrqlK5W+xkUIAizTG3+L+3/1yEy43FgPdnAJGrl5u+0R6iS6hbvmXVymtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0PaEpiqQw3fJzJ1Gd6V+k6HsVEtvxL+CHJBtqyVK4U=;
	b=nyCfoH6NnoH5BfhRX5Hhe4/mGsgcyAqDJu7SWu/JybFw67x+ayDQpRrumZvVJ5OvK6FD
	 6EvknTd2PEgu0W8tSaNGF3GJZ5yii2iQteUm69tJCp2j3yijJVlk4IC3zvLFzN65/ld8q
	 zEdLUyf/DpItume61RLSEfTKudbhX7gZaaPXwFqZbvBlpj5/FrQsh0ea2Bt5C8qT/gR+K
	 eFPEQmun/sDtcKmMsIEBTXcyPC+BKgzl6SqTYfJl4wpZaQU+fQ+LVJyyPSE+hO5iqeJKa
	 iOqyregd/M4tni+y2lu2GK8z/94Qhy3MRaFV+dEiOnfCg83m5vj0R0nXNm+eRzGYbeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHUzpJ8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84D7606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHUzpJ8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4221F00936;
	Sun, 13 Dec 2026 23:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204564;
	bh=c0PaEpiqQw3fJzJ1Gd6V+k6HsVEtvxL+CHJBtqyVK4U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XHUzpJ8S0q9ArfE5/1ipCqGFgSTmwzirflpKEal3fCmCcvbejAF1dAubPFoZszgYC
	 ydvvFWkCHGQ03nLOt+SiqIA9E7lD5qrkC7T9lRcbwYC5l4z4Tnhf5M2PRatv24EdvC
	 lWkGlSrqQp1lyWy12vkSgzXhwPiviN2kWja9G7aL/Ebaf435TiKLHMupkPxjociQkF
	 A4NARcQkhsmlNPOVDRdIlWFIMpWAtC6NnCkbRgoGBZrKe7wMVr+9VwaSjD0BHsOK2P
	 ojkdr83LIOLaCCt3RtEpYGjqsChSHTmvisNlMUiAZ45G6z5UUPV+PkA05k4y9xGIpv
	 WeFQF8i7j+bmA==
Message-ID: <sashiko-outbox-267447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/16] lpfc: Improve handling of fabric controller FW
 registration failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-3-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-3-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:29:23 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] scsi: lpfc: UAF race in lpfc_mbx_cmpl_fc_reg_login() with
  dev_loss_tmo
- [Medium] scsi: lpfc: UAF and double-put in lpfc_issue_els_scr()/rdf()
  error unwind
- [Medium] scsi: lpfc: lpfc_reg_fab_ctrl_node() sets state after issuing
  mailbox
- [Medium] scsi: lpfc: lpfc_reg_fab_ctrl_node() lacks NLP_REG_LOGIN_SEND
  guard
- [Medium] lpfc: lpfc_mbx_cmpl_fc_reg_login() leaks
  NLP_IN_RECOV_POST_DEV_LOSS on error
- [Low] scsi: lpfc: commit message omits Fixes trailers for historical
  bugs
--

commit 0df37ef923df81bfe3b28c2156a56707a2a22d1a
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Improve handling of fabric controller FW registration failure
>
>         If FW registration for the fabric controller fails, clear the
>         NLP_REG_LOGIN_SEND flag. Conditionally call lpfc_drop_node().
>
>         Add NLP_DROPPED guard in lpfc_issue_els_scr and lpfc_issue_els_rdf
>         node_created error exit paths to prevent a double put of the
>         initial reference.
>
>         In lpfc_reg_fab_ctrl_node, move setting of NLP_REG_LOGIN_SEND
>         flag after successfully taking a nodelist reference and add a
>         corresponding clear in the MBX_NOT_FINISHED failure path.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes three existing bugs, so should the commit message include
Fixes: tags?

  Fixes: fe83e3b9b422 ("scsi: lpfc: Fix node handling for Fabric Controller=
 and Domain Controller")
  Fixes: ef47575fd982 ("scsi: lpfc: Refactor cleanup of mailbox commands")
  Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Control=
ler ndlps")

> diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
> index feaa0ee17c0bb..a47e4c2eb7950 100644
> --- a/drivers/scsi/lpfc/lpfc_els.c
> +++ b/drivers/scsi/lpfc/lpfc_els.c

[ ... ]

> @@ -3380,9 +3379,12 @@ lpfc_reg_fab_ctrl_node(struct lpfc_vport *vport, s=
truct lpfc_nodelist *fc_ndlp)
>  	}
> =20
>  	mbox->vport =3D vport;
> +	set_bit(NLP_REG_LOGIN_SEND, &fc_ndlp->nlp_flag);
> +
>  	rc =3D lpfc_sli_issue_mbox(phba, mbox, MBX_NOWAIT);
>  	if (rc =3D=3D MBX_NOT_FINISHED) {
>  		rc =3D -ENODEV;
> +		clear_bit(NLP_REG_LOGIN_SEND, &fc_ndlp->nlp_flag);
>  		lpfc_nlp_put(fc_ndlp);
>  		goto out;
>  	}

[Severity: Medium]
Can lpfc_mbx_cmpl_fc_reg_login() run before lpfc_reg_fab_ctrl_node()
transitions fc_ndlp to NLP_STE_REG_LOGIN_ISSUE?

lpfc_reg_fab_ctrl_node() queues the mailbox without holding a local
reference and sets NLP_STE_REG_LOGIN_ISSUE afterward.  A concurrent
lpfc_host_reset_handler() -> lpfc_offline_prep() ->
lpfc_sli_mbox_sys_flush() can complete the mailbox with MBX_NOT_FINISHED
in that window:

CPU0                              CPU1
lpfc_reg_fab_ctrl_node()
  lpfc_sli_issue_mbox(...)
                                  lpfc_sli_mbox_sys_flush()
                                    lpfc_mbx_cmpl_fc_reg_login()
                                      lpfc_drop_node(vport, ndlp)
                                      lpfc_nlp_put(ndlp)  /* frees ndlp */
  lpfc_nlp_set_state(...,
    NLP_STE_REG_LOGIN_ISSUE)  <-- use-after-free

For an existing unregistered node (for example in NLP_STE_NPR_NODE),
lpfc_drop_node() drops the initial reference and the mailbox put frees
fc_ndlp before lpfc_nlp_set_state() writes to it.  For a newly created
node still in NLP_STE_UNUSED_NODE, lpfc_drop_node() returns early without
dropping the initial reference, and lpfc_nlp_set_state() then moves the
failed node into NLP_STE_REG_LOGIN_ISSUE with no mailbox in flight.

Setting NLP_STE_REG_LOGIN_ISSUE before lpfc_sli_issue_mbox() (reverting on
MBX_NOT_FINISHED) and holding a local reference across the call would
avoid both races.

[Severity: Medium]
Does lpfc_reg_fab_ctrl_node() guard against a REG_LOGIN mailbox already in
flight?

The function only checks NLP_RPI_REGISTERED on entry, not
NLP_REG_LOGIN_SEND.  If an SCR timeout in lpfc_cmpl_els_disc_cmd() retries
lpfc_issue_els_scr() while the first REG_LOGIN mailbox is still queued, a
second call can clear NLP_REG_LOGIN_SEND on MBX_NOT_FINISHED even though
the first mailbox is still pending.

Similarly, if both mailboxes are queued and the first fails,
lpfc_mbx_cmpl_fc_reg_login() clears NLP_REG_LOGIN_SEND and calls
lpfc_drop_node() -> lpfc_unreg_rpi(), which skips unregistering the RPI
because both NLP_RPI_REGISTERED and NLP_REG_LOGIN_SEND are now clear while
the second REG_LOGIN is still pending.  Checking or claiming
NLP_REG_LOGIN_SEND on entry would prevent duplicate submissions.

[ ... ]

> @@ -3618,7 +3620,7 @@ lpfc_issue_els_scr(struct lpfc_vport *vport, uint8_=
t retry)
>  out_free_iocb:
>  	lpfc_els_free_iocb(phba, elsiocb);
>  out_node_created:
> -	if (node_created)
> +	if (node_created && !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
>  		lpfc_nlp_put(ndlp);
>  	return 1;
>  }
> @@ -3918,7 +3920,7 @@ lpfc_issue_els_rdf(struct lpfc_vport *vport, uint8_=
t retry)
>  out_free_iocb:
>  	lpfc_els_free_iocb(phba, elsiocb);
>  out_node_created:
> -	if (node_created)
> +	if (node_created && !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
>  		lpfc_nlp_put(ndlp);
>  	return err;
>  }

[Severity: Medium]
Can jumping to out_free_iocb when lpfc_nlp_get(ndlp) returns NULL cause a
use-after-free and double put on ndlp at out_node_created?

In lpfc_issue_els_scr(), when node_created is true, no extra local
reference is held on ndlp.  If a concurrent lpfc_host_reset_handler() ->
lpfc_sli_mbox_sys_flush() fails the REG_LOGIN mailbox before
lpfc_nlp_get(ndlp), lpfc_drop_node() and the mailbox put free ndlp.

lpfc_nlp_release() zeroes ndlp->nlp_flag and ndlp->vport before returning
ndlp to phba->nlp_mem_pool.  lpfc_nlp_get(ndlp) then returns NULL and
falls through to out_node_created, where test_and_set_bit() writes to
freed memory, sees 0, and calls lpfc_nlp_put(ndlp) again.

That second put dereferences NULL ndlp->vport in lpfc_debugfs_disc_trc()
or corrupts a reused node, and lpfc_issue_els_rdf() has the same
fallthrough on a failed lpfc_nlp_get(ndlp).  Skipping out_node_created
when lpfc_nlp_get() returns NULL avoids touching the freed node.

> diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hb=
adisc.c
> index b447b9acfe7bf..96734c0e4e7cc 100644
> --- a/drivers/scsi/lpfc/lpfc_hbadisc.c
> +++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
> @@ -4460,6 +4460,19 @@ lpfc_mbx_cmpl_fc_reg_login(struct lpfc_hba *phba, =
LPFC_MBOXQ_t *pmb)
>  		lpfc_printf_vlog(vport, KERN_ERR, LOG_TRACE_EVENT,
>  				 "0933 %s: Register FC login error: 0x%x\n",
>  				 __func__, mb->mbxStatus);
> +
> +		clear_bit(NLP_REG_LOGIN_SEND, &ndlp->nlp_flag);
> +
> +		/* If node is not registered with either a transport or
> +		 * fw call drop node to move the node state to UNUSED,
> +		 * remove the initial reference and trigger node release
> +		 * when other references are removed. If registered,
> +		 * don't change node state.
> +		 */
> +		if (!test_bit(NLP_RPI_REGISTERED, &ndlp->nlp_flag) &&
> +		    !(ndlp->fc4_xpt_flags & (SCSI_XPT_REGD | NVME_XPT_REGD)))
> +			lpfc_drop_node(vport, ndlp);
> +
>  		goto out;
>  	}

[Severity: High]
Can this check race with lpfc_dev_loss_tmo_callbk() and free ndlp while
dev_loss_tmo is still accessing it?

lpfc_unregister_remote_port() calls fc_remote_port_delete() and drops the
transport kref immediately while leaving SCSI_XPT_REGD set.  When
dev_loss_tmo fires, lpfc_dev_loss_tmo_callbk() runs without a kref and
clears SCSI_XPT_REGD under ndlp->lock before calling lpfc_nlp_get(ndlp).

Because lpfc_mbx_cmpl_fc_reg_login() reads fc4_xpt_flags without
ndlp->lock and does not check NLP_IN_DEV_LOSS, a failing REG_LOGIN can
free ndlp in that window:

CPU0                              CPU1
                                  lpfc_dev_loss_tmo_callbk()
                                    set_bit(NLP_IN_DEV_LOSS, ...)
                                    spin_lock_irqsave(&ndlp->lock, ...)
                                    ndlp->fc4_xpt_flags &=3D ~SCSI_XPT_REGD
                                    spin_unlock_irqrestore(&ndlp->lock)
lpfc_mbx_cmpl_fc_reg_login()
  lpfc_drop_node(vport, ndlp)
  lpfc_nlp_put(ndlp)  /* frees ndlp */
                                    lpfc_nlp_get(ndlp)  <-- use-after-free

lpfc_nlp_get(ndlp) then acquires ndlp->lock on freed or reused mempool
memory.  Taking ndlp->lock while testing fc4_xpt_flags and
!test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag), as lpfc_cmpl_els_fdisc()
does, would close this race.

[Severity: Medium]
Does this error path leave NLP_IN_RECOV_POST_DEV_LOSS set in
ndlp->save_flags after lpfc_drop_node() drops the initial reference?

If dev_loss_tmo fires while a first REG_LOGIN mailbox is in flight,
lpfc_dev_loss_tmo_handler() sets NLP_IN_RECOV_POST_DEV_LOSS and keeps the
initial reference.  If a second REG_LOGIN is queued via an SCR retry and
the first fails, lpfc_drop_node() sets NLP_DROPPED and drops that ref.

When the second REG_LOGIN succeeds, lpfc_check_nlp_post_devloss() sees the
stale NLP_IN_RECOV_POST_DEV_LOSS bit and clears NLP_DROPPED without taking
a kref.  lpfc_nlp_set_state() to NLP_STE_UNMAPPED_NODE then sees
NLP_DROPPED clear and skips restoring the initial reference.

Without that initial reference, the next lpfc_unregister_remote_port()
drops kref to 0 and frees ndlp while rport->dd_data->pnode still points to
it with dev_loss_tmo armed.  Clearing NLP_IN_RECOV_POST_DEV_LOSS on this
error path prevents the missing refcount restoration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D2
