Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917104;
	b=j/OjYka8aiIi/koVJFlInpMm6aC6+xf4RuT+AQfUhChXulo8DkFXrSvenco4rRD/BRMg
	 mG0WURf2xbyEAZFuaNIaoLamIosVHnPG07Pv6q0FWo3CE+b8xeDxtAHVs+sjSbSlsXuA3
	 ckPovtKyS5+eWqDe6XLGMpVE9vqjzk2V1u1+srFmk/HyZKn86EtAVNfaIuJ2UzIl/0RyC
	 nv05SmdnMn/rfJC+3MFVLi6WMp2eyK3ZXWBuidNa6fCuKDv3y+fFQOoKhgRN8/EJn2ppD
	 ZN8FkcwydOUENPNIKxZiQaSrOdV9LGmTqC4JnN9mECMmbIUUpzkUys+0vTG3y2LRiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5XYNuch6aHPD+dNOVVv2DbhitAKvJemAMLX1BOMX3u0=;
	b=YOdmh4Xln5bxzcH4n1eGliipltHjq1TlHyesf9GY+90yzNUir86SgcCGfs/0oJNePpwq
	 kZ8qeRp3jtuWuO/mjMXa6pyiAGZc7U5F5BE8JeJkq/LH2fGeYJjDzAc5wjGYIC+FQfbAs
	 YCDuJOlnwW6JCpDLwzRaVOzfzHWlBLNhEaoVraCeJLeqV0kF7jrVNBDJ+ALyuq4i0SBlf
	 98wHUGU2Xw2vYtbETFg7yiaM/4Hzk/HgJlw3avAEiVikX25l5MQLHvflJPtQ5MX68+b2M
	 MgyUZSpSkU0MqgMCWj7uEmSs/suoRHpDQEp+mzPtD6q+dgnX6Qk/4YQthJM0X3YpE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPM0n4Ej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F09606A33A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPM0n4Ej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09BE1F00A06;
	Thu, 10 Dec 2026 15:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917103;
	bh=5XYNuch6aHPD+dNOVVv2DbhitAKvJemAMLX1BOMX3u0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPM0n4EjRUlDUVYAQa15k+aExp8RcciGDplbuVRz/B8ZpBguwqEQmOrLnMT7HFmL6
	 GodoisWmuLGJDmUbWOvfwtJm4dU8ewe+gkIIm3Mw5uvqooJ2Pyn9VjUy+mOGC3CntU
	 BycxV9HNBDAFiYs/IXunZerS5bA0bQ5e+pa0w+MIN5nCCPwZoXxHxypGA0UhzbdK4O
	 1iDuCsGqwaXZcMt3Lkw14v1wSCPiLLVebKVxcDANG3MNN+DInnd+cj893R9prgA8u3
	 b9BvzJWfcx8fLz33Pa4CGwdiq09sD/uEXdwQYU1/XDQJwdHctkLzv7QHVwXhYaTxWV
	 eSXg7n1hqIBzw==
Message-ID: <sashiko-outbox-261481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] scsi: qla2xxx: Do not requeue a linked GNL fcport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-5-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-5-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:38:23 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] scsi: qla2xxx: external gnl_entry unlink races
  qla24xx_async_gnl_sp_done()
- [High] scsi: qla2xxx: unlinking gnl_entry leaks FCF_ASYNC_ACTIVE and
  wedges login
- [Medium] scsi: qla2xxx: qla24xx_async_gnl() checks FCF_ASYNC_SENT
  before gnl_entry
- [Medium] scsi: qla2xxx: premature gnl.sent reset in
  qla2x00_abort_isp_cleanup()
- [Medium] qla2xxx: unlocked FCF_ASYNC_ACTIVE clear in
  qla24xx_async_gnl()
- [Low] scsi: qla2xxx: Fixes trailer references unknown SHA aef96223c40f
--

commit 2008aa573b68c465cf0d00c274fa9cc6536a8450
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Do not requeue a linked GNL fcport
>
> FCF_ASYNC_SENT is shared with login and PRLI. Completion, ISP abort,
> and session teardown clear it without unlinking fcport->gnl_entry, so
> a later qla24xx_async_gnl() can list_add_tail() a node that is still
> queued.
>
> Under sess_lock, skip the add when gnl_entry is already linked. That
> skip must not share goto done with the FCF_ASYNC_SENT path: done
> clears FCF_ASYNC_ACTIVE and would let login race GNL completion.
> Keep ACTIVE and return QLA_SUCCESS when the port is already queued.
> The SENT skip still drops ACTIVE.
>
> If qla2x00_get_sp() fails, unlink the port, clear gnl.sent, and
> repost one waiter. Unlink on session free and during ISP abort
> cleanup so a destroyed or reset port is not left on vha->gnl.fcports.
>
> Cc: stable@vger.kernel.org
> Fixes: aef96223c40f ("scsi: qla2xxx: Fix double addition of fcport to gnl=
.fcport list")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
SHA aef96223c40f does not exist in the repository history.  Should this
reference commit ce95a64f06d0 ("scsi: qla2xxx: Fix double addition of fcport
to gnl.fcport list") instead?

> diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_i=
nit.c
> index 6bc4f415947be..a464c398ea343 100644
> --- a/drivers/scsi/qla2xxx/qla_init.c
> +++ b/drivers/scsi/qla2xxx/qla_init.c
> @@ -1165,10 +1165,27 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, =
fc_port_t *fcport)
>  	    "Async-gnlist WWPN %8phC \n", fcport->port_name);
> =20
>  	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
> +	/*
> +	 * FCF_ASYNC_SENT is shared with login and PRLI. Skipping
> +	 * because SENT is set means we did not queue; drop ACTIVE.
> +	 * gnl_entry already linked means the port is still on the
> +	 * GNL list (SENT may have been cleared by abort/completion).
> +	 * Keep ACTIVE and succeed so login cannot race GNL done.
> +	 */
>  	if (fcport->flags & FCF_ASYNC_SENT) {
>  		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
> +		ql_dbg(ql_dbg_disc, vha, 0xffff,
> +		       "Async-gnlist SENT skip WWPN %8phC flags %x\n",
> +		       fcport->port_name, fcport->flags);
>  		goto done;
>  	}
> +	if (!list_empty(&fcport->gnl_entry)) {
> +		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
> +		ql_dbg(ql_dbg_disc, vha, 0xffff,
> +		       "Async-gnlist already queued WWPN %8phC\n",
> +		       fcport->port_name);
> +		return QLA_SUCCESS;
> +	}
>  	fcport->flags |=3D FCF_ASYNC_SENT;
>  	qla2x00_set_fcport_disc_state(fcport, DSC_GNL);
>  	fcport->last_rscn_gen =3D fcport->rscn_gen;

[Severity: Medium]
Does checking FCF_ASYNC_SENT before !list_empty(&fcport->gnl_entry) defeat
the already-queued guard?

When qla24xx_async_gnl() queues a port on vha->gnl.fcports, it sets
FCF_ASYNC_SENT and links fcport->gnl_entry, so both checks are true for a
normally queued port.  A duplicate QLA_EVT_GNL work item hits the
FCF_ASYNC_SENT branch first, jumps to done:, clears FCF_ASYNC_ACTIVE, and
returns QLA_FUNCTION_FAILED.

If another completion then clears the shared FCF_ASYNC_SENT flag while
fcport->gnl_entry is still queued, both flags are zero and login can race
qla24xx_async_gnl_sp_done().  Checking !list_empty(&fcport->gnl_entry) first
would preserve FCF_ASYNC_ACTIVE and return QLA_SUCCESS for queued ports.

[ ... ]

> @@ -1222,6 +1239,29 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, f=
c_port_t *fcport)
>  	sp->u.iocb_cmd.u.mbx.in_mb[0] =3D MBS_COMMAND_ERROR;
>  	qla24xx_async_gnl_sp_done(sp, QLA_COMMAND_ERROR);
>  	fcport->flags &=3D ~(FCF_ASYNC_SENT);
> +	goto done;
> +
> +done_unlink_gnl:
> +	/*
> +	 * No SRB was started, so gnl_sp_done will not drain the list.
> +	 * Unlink this port, drop gnl.sent, and repost one waiter.
> +	 */
> +	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
> +	list_del_init(&fcport->gnl_entry);
> +	fcport->flags &=3D ~FCF_ASYNC_SENT;
> +	vha->gnl.sent =3D 0;
> +	if (!list_empty(&vha->gnl.fcports)) {
> +		fc_port_t *next, *tf;
> +
> +		list_for_each_entry_safe(next, tf, &vha->gnl.fcports,
> +					 gnl_entry) {
> +			list_del_init(&next->gnl_entry);
> +			next->flags &=3D ~(FCF_ASYNC_SENT | FCF_ASYNC_ACTIVE);
> +			if (qla24xx_post_gnl_work(vha, next) =3D=3D QLA_SUCCESS)
> +				break;
> +		}
> +	}
> +	spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
>  done:
>  	fcport->flags &=3D ~(FCF_ASYNC_ACTIVE);
>  	return rval;

[Severity: Medium]
Can clearing FCF_ASYNC_ACTIVE at done: outside sess_lock race with
concurrent updates to fcport->flags?

fcport->flags is a plain uint32_t bitmask.  In done_unlink_gnl:, sess_lock
is dropped after clearing FCF_ASYNC_SENT and vha->gnl.sent, and on the
FCF_ASYNC_SENT skip path above, sess_lock is dropped before ql_dbg() while
another async command or session teardown is in flight.

Between unlocking sess_lock and the unlocked read-modify-write at done:, an
in-flight login completing in qla24xx_logio_entry() ->
qla2x00_async_login_sp_done() can set device flags such as FCF_FCP2_DEVICE
and post follow-up work that sets FCF_ASYNC_ACTIVE.  The unlocked clear at
done: can then lose those flag updates or wipe FCF_ASYNC_ACTIVE for the new
work item, letting qla2x00_relogin() start duplicate discovery.

Clearing FCF_ASYNC_ACTIVE under sess_lock before unlocking on both paths
avoids this race.

[ ... ]

> @@ -7610,18 +7650,28 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
>  	}
> =20
>  	/* Clear all async request states across all VPs. */
> +	spin_lock_irqsave(&ha->tgt.sess_lock, flags);
>  	list_for_each_entry(fcport, &vha->vp_fcports, list) {
>  		fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
>  		fcport->scan_state =3D 0;
> +		list_del_init(&fcport->gnl_entry);
>  	}
> +	vha->gnl.sent =3D 0;
> +	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
>  	spin_lock_irqsave(&ha->vport_slock, flags);
>  	list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
>  		if (vp->vp_idx && !vp->flags.delete_progress) {
>  			atomic_inc(&vp->vref_count);
>  			spin_unlock_irqrestore(&ha->vport_slock, flags);
> =20
> -			list_for_each_entry(fcport, &vp->vp_fcports, list)
> -				fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
> +			spin_lock_irqsave(&ha->tgt.sess_lock, flags);
> +			list_for_each_entry(fcport, &vp->vp_fcports, list) {
> +				fcport->flags &=3D ~(FCF_LOGIN_NEEDED |
> +				    FCF_ASYNC_SENT);
> +				list_del_init(&fcport->gnl_entry);
> +			}
> +			vp->gnl.sent =3D 0;
> +			spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
> =20
>  			spin_lock_irqsave(&ha->vport_slock, flags);
>  			/* Reference held under vport_slock keeps vp valid. */

[Severity: Medium]
Can resetting vha->gnl.sent and vp->gnl.sent here allow a second GNL IOCB
to be submitted while an earlier GNL SRB is still outstanding?

On IS_P3P_TYPE(ha), vha->flags.online stays set until after
qla82xx_chip_reset_cleanup() finishes its 2-second wait with firmware still
running, and vp->flags.online is not cleared here for NPIV virtual ports.
Callers such as qla2xxx_eh_host_reset() (via qla82xx_fcoe_ctx_reset()) and
qla2xxx_disable_port() enter qla2x00_abort_isp_cleanup() with
qla2x00_reset_active(vha) false:

CPU0                              CPU1
qla2x00_abort_isp_cleanup()
  vha->gnl.sent =3D 0;
                                  qla24xx_async_gnl()
                                    vha->gnl.sent =3D=3D 0 -> sets 1
                                    qla2x00_start_sp()  <-- 2nd GNL IOCB
  qla82xx_chip_reset_cleanup()
  qla2x00_abort_all_cmds()

Both IOCBs share the same vha->gnl.ldma DMA buffer, so firmware DMA and
host reads can race and corrupt loop_id_map or create bogus sessions.  Even
when ABORT_ISP_ACTIVE is set, qla2x00_abort_all_cmds() completes the old
GNL SRB afterward and clears gnl.sent under a newly queued GNL.

Unlinking gnl_entry and clearing gnl.sent after qla82xx_chip_reset_cleanup()
and qla2x00_abort_all_cmds() have drained prior GNL SRBs avoids this window.

[Severity: High]
Does unlinking fcport->gnl_entry without clearing FCF_ASYNC_ACTIVE wedge
relogin for piggybacked GNL waiters?

When fcportB piggybacks on an in-flight GNL SRB started by fcportA,
qla24xx_post_gnl_work() sets FCF_ASYNC_ACTIVE on fcportB while sp->fcport
points only to fcportA.  qla24xx_async_gnl_sp_done() is the only place that
clears fcportB's FCF_ASYNC_ACTIVE when draining vha->gnl.fcports.

Here, unlinking fcport->gnl_entry on base vha and virtual ports before
qla2x00_abort_all_cmds() clears only FCF_ASYNC_SENT, so when
qla24xx_async_gnl_sp_done() later runs it clears FCF_ASYNC_ACTIVE only on
sp->fcport and leaves fcportB stuck with FCF_ASYNC_ACTIVE set.
qlt_free_session_done() has the same issue: sess remains on vha->vp_fcports
and triggers RELOGIN_NEEDED, but unlinking sess->gnl_entry clears only
FCF_ASYNC_SENT.

Because qla2x00_relogin() and qla24xx_fcport_handle_login() skip ports with
FCF_ASYNC_ACTIVE set and re-arm RELOGIN_NEEDED, the affected port never
logs back in and keeps DPC polling continuously.  Clearing FCF_ASYNC_ACTIVE
under sess_lock whenever !list_empty(&fcport->gnl_entry) before
list_del_init() in both functions fixes this.

> diff --git a/drivers/scsi/qla2xxx/qla_target.c b/drivers/scsi/qla2xxx/qla=
_target.c
> index 4bdf625c3dc0a..cef50d1063d20 100644
> --- a/drivers/scsi/qla2xxx/qla_target.c
> +++ b/drivers/scsi/qla2xxx/qla_target.c
> @@ -1133,6 +1133,8 @@ void qlt_free_session_done(struct work_struct *work)
>  	}
> =20
>  	sess->explicit_logout =3D 0;
> +	/* Drop GNL membership before the session can be freed. */
> +	list_del_init(&sess->gnl_entry);
>  	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
> =20
>  	qla2x00_dfs_remove_rport(vha, sess);

[Severity: High]
Can unlinking sess->gnl_entry here (and fcport->gnl_entry in
qla2x00_abort_isp_cleanup()) corrupt traversal in
qla24xx_async_gnl_sp_done()?

qla24xx_async_gnl_sp_done() splices vha->gnl.fcports onto a stack-local
list h, drops sess_lock, and iterates h with list_for_each_entry_safe():

drivers/scsi/qla2xxx/qla_init.c:qla24xx_async_gnl_sp_done() {
	...
	list_for_each_entry_safe(fcport, tf, &h, gnl_entry) {
		spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
		list_del_init(&fcport->gnl_entry);
		fcport->flags &=3D ~(FCF_ASYNC_SENT | FCF_ASYNC_ACTIVE);
		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
		ea.fcport =3D fcport;

		qla24xx_handle_gnl_done_event(vha, &ea);
	}
	...
}

Because list_for_each_entry_safe() caches the next entry tf outside
sess_lock, a concurrent list_del_init() on tf breaks the loop:

CPU0                              CPU1
qla24xx_async_gnl_sp_done()
  h =3D [A, B], fcport =3D A, tf =3D B
  qla24xx_handle_gnl_done_event()
                                  qlt_free_session_done()
                                    lock(&sess_lock)
                                    list_del_init(&B->gnl_entry)
                                    unlock(&sess_lock)
  fcport =3D B
  tf =3D list_next_entry(B, ...)    <-- B->next =3D=3D B, spins forever

Since &B->gnl_entry !=3D &h, CPU0 spins indefinitely in IRQ or softirq
context.  If B is re-added to vha->gnl.fcports before CPU0 reads B->next,
the loop instead walks onto &vha->gnl.fcports, treats struct scsi_qla_host
as an fc_port_t, and corrupts it.

Draining h in qla24xx_async_gnl_sp_done() by popping
list_first_entry_or_null(&h, ...) and calling list_del_init() under
sess_lock on each iteration avoids holding an unlocked lookahead pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D4
