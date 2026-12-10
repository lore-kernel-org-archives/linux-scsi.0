Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916770;
	b=SXY7HbcIgNMChX6SXoWKAvSF+A8v+Pyw770amaxyo3YPUXigJr/8qGhnl5ZUKYhyPnVM
	 7qlNmjnoEou35/pOCeZ/42So767Zsv4rUvPkrne1eKcRw7f+6sBZ0nEuXBZxpOzi16NtI
	 seqh1BM69xQ7qGo4EfSrBNR7IpkP5wb4dmNtFpauSRk9lHwrX9bsnmp50vsZycsahAmHN
	 FQx4jjR8nw3bf+5c2ecFbSKkJ2gSd20jgOWJLXS9f5J93LR98fFNOHTP18ARNe2xzbOIh
	 27DxbZXR+VvUwdVKzeVMjwWur1wOrbAAbPvusUEvjQDjNNWR4xSNx8BHNpV4tlrKVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tw4eyWQoSC8wWDRg4ilO4BsXzI7p3/yWRsBHyL1OD0o=;
	b=Z/ReDU63xrCMDV55Xq2e37bHkQy8v5PgANHt2IBTNmbDQ7IFRGoP7Ded/lyHU5xDNqkm
	 JOpecYDBgcOxrAFYPJBU+Vl3q8jNEn8DYzxPKnRUYe8CfFnJS1NqNPQb/IIaM2tYqJBPU
	 wrmpcIGUp49VPXfqbX258hwx986ZRgDUeD/UYNmOnx+kbAa195suhQT9PrzzaL6211YyU
	 4xyb/StGjPfR3NotRLKhA/9VAt3D2ja7HJ4To1g3DsCeTjeav9+ZfDbIhu5epGSN9CI47
	 o9keqlHPE6/bQ3o659lL0BHoeNElpbLNIONOcj4JU0cczQuGgoqweVwFEwICT80veLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sx3GLyWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA53606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sx3GLyWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8FEF1F0092B;
	Thu, 10 Dec 2026 15:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916769;
	bh=Tw4eyWQoSC8wWDRg4ilO4BsXzI7p3/yWRsBHyL1OD0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sx3GLyWUW6d3o0RFpsFzb2AuXEsyd5k9ZPPryEi6KB44yyL1EM6hmqbYBn5INsScR
	 N60pXXPssxFpFytlseTij3mA3iqNAd/a64MIhauypUtKsCFXfdGZCWNe+YwPUf1+io
	 m8CqZkR1G2HMk1b6JokMbmF6u44hE8H5cj7D1sKFJrRuQce5fjpm3T9/iTVOP6q1S9
	 TNriFmh29Z6NHvQ/wXof9XhvVgFUDpFde4shqASXPAYJ9BV3FxXCuFQoKSaeJiqDb2
	 QPmD4EE50SMwSbCDiyGLGBL2eLQy50LoJccQ5aHkCQ8YIIzEodK5y2B3gvwSXGjZAF
	 j5fGt8f4pTM/w==
Message-ID: <sashiko-outbox-261466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/12] scsi: qla2xxx: Refresh tvp in remaining vp_list
 walkers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-2-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-2-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:32:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: qla2xxx: break on unlinked vp skips healthy vports
  after ISP reset
- [Low] scsi: qla2xxx: Fixes trailer cites unknown SHA f285c7d1bb38
--

commit 8a9e1a94d80ff858d54c4aab2cf9cf180a507788
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Refresh tvp in remaining vp_list walkers
>
> list_del_init() leaves a removed vport's list.next pointing at itself.
> list_for_each_entry_safe samples tvp before dropping vport_slock and
> does not hold a reference on that successor. After the lock is taken
> again the iterator follows the stale tvp, which is a use-after-free
> once scsi_host_put() has run, or a hard lockup with the lock held and
> interrupts disabled when the self-pointer never matches the list head.
>
> qla2x00_do_dpc_all_vps() and qla2x00_alert_all_vps() already reload tvp
> after re-locking. Do the same in qla2x00_quiesce_io(),
> qla2x00_abort_isp_cleanup(), qla2x00_abort_isp(),
> qla82xx_restart_isp(), and qla_pci_error_cleanup(). If the current vp
> was unlinked, stop the walk.
>
> Cc: stable@vger.kernel.org
> Fixes: f285c7d1bb38 ("scsi: qla2xxx: Fix use-after-free races during vpor=
t deletion")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The commit referenced in the Fixes tag does not exist in the repository.
Should it be updated to:

  Fixes: 6efeebad338c ("scsi: qla2xxx: Fix use-after-free races during vpor=
t deletion")

> diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_i=
nit.c
> index bd98de1d50a86..167e132cec4d0 100644
> --- a/drivers/scsi/qla2xxx/qla_init.c
> +++ b/drivers/scsi/qla2xxx/qla_init.c

[ ... ]

> @@ -7810,6 +7834,14 @@ qla2x00_abort_isp(scsi_qla_host_t *vha)
>  				/* Reference held under vport_slock keeps vp valid. */
>  				atomic_dec(&vp->vref_count);
>  				wake_up(&vp->vref_waitq);
> +				/*
> +				 * list_del_init() makes a removed successor point
> +				 * at itself. Reload tvp or the safe iterator spins
> +				 * with vport_slock held.
> +				 */
> +				if (list_empty(&vp->list))
> +					break;
> +				tvp =3D list_next_entry(vp, list);
>  			}
>  		}
>  		spin_unlock_irqrestore(&ha->vport_slock, flags);

[Severity: Medium]
Can breaking out of the ha->vp_list walk here leave healthy vports offline
after an ISP reset?

If a concurrent vport deletion times out waiting for vp->vref_count and
forcibly unlinks vp while qla2x00_abort_isp() is inside
qla2x00_vp_abort_isp(vp), list_empty(&vp->list) becomes true and the loop
terminates early:

CPU0                                CPU1
qla2x00_abort_isp()
  lock(&ha->vport_slock)
  atomic_inc(&vp->vref_count)
  unlock(&ha->vport_slock)
  qla2x00_vp_abort_isp(vp)
                                    qla24xx_vport_delete(vp)
                                      qla24xx_deallocate_vp_id(vp)
                                        wait for vref_count =3D=3D 0 (10s)
                                        timeout -> list_del_init(&vp->list)
  lock(&ha->vport_slock)
  if (list_empty(&vp->list))
    break;  <-- skips remaining vports

Unlike qla2x00_do_dpc_all_vps(), qla2x00_abort_isp() is a one-shot
post-reset recovery path.  Any healthy vports after vp never get
qla2x00_vp_abort_isp() and qla24xx_enable_vp() called, so they stay
disabled in firmware until manual intervention or another ISP reset.

The same issue applies to qla82xx_restart_isp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D1
