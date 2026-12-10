Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916662;
	b=2OA0vVE/gyYbvlJwH1vB1wnU3yxG92qLjifZ1goaX2WC+2VMdRt8Mf1l/jKblgkZZLjF
	 GPvz6xwnYhxVr4C14TXkBFf4nYP2UciPKEaPTY5KuKXb/UDKNG3M284HASuQpCdRVShdc
	 05f+Ulft9K5ZWjgZr/neGxBV7HTTy8IIFaSGCuMv8Zq+SuxKrVznq/NVolxS7ya9eOfj+
	 qMLByPnEGFzBfaeB2oqYAcNA1qotNKYDNMFffz8/uBIOwhrcy1PVuWq14rl1cnOKTjQD5
	 mnY/46NOeggqL4tGhiHdqHorQxbtopjRSEtxnQvE5MXNrHnZGOCH5SGYkotE8+4KoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WvZQGI33wuaFjEzDrB6PcfOChtopHERfCYvOjvTH7pI=;
	b=SnFirKGj8UbvQIXDs42U5MbdbS2therlD8G7mzpHhn91cMbDW0e6Y4LES9/Ad/CepFCz
	 apZbdY5eN5M50tnaNaftcIdtfrfM3oyH4JXvVRIrdxQxlOEl7q18MWMHORuxJwjU0LaGN
	 MPdlFHYDk6kqce1uD/lXvl8l1amUCBqw7ID4Y05weRRrQkYeCEekA9gE+SgvpZpOcu4/M
	 +ywzikOJ7qcYZQvY8y1KhzzPmSJ+9mBGBO/dPiaeOLRp4/9J2bhDy2oSu+16UwCy4nfsT
	 yNXs/RnSfcrmGe82+mwJsYRSQ2U2K9S3Y657QDY9wEjm0nusY+dMpZ2VbN3wMGs5X8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpAycU4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31D0606A327
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpAycU4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB9B1F0092B;
	Thu, 10 Dec 2026 15:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916662;
	bh=WvZQGI33wuaFjEzDrB6PcfOChtopHERfCYvOjvTH7pI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpAycU4gsOPO63+U9ll72zH/15DdwHcxIA4JfG56SVVTdyItArr6YxvLkEYLpRSsB
	 K+Ho3WqQcSu8essdFNf65RN1oGh9hDja7NiWM5Pv2hjXtvysskrZ1bZZtZyeb2Jh3W
	 +m9cVxVGHSYDUvdUqXUubLW/95FaSuNn8Y3HcyB6i3K0HSTvbtlNH942sHPpNu2kkV
	 IEaVsfQEzb/gcSqkAjxPhIsNnteuHrxBfk1uf+tS5/O6y2uGTiiTFZY4Y8drOLJYE2
	 lSBHF/7+USEtG7RuXqdrBLcQqIy0LyTCZZ8uZlZ/uWO6GGAdFIgYnsyCFL/5zhlFxe
	 7L/JufKp/DL4w==
Message-ID: <sashiko-outbox-261450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] scsi: qla2xxx: Drop vport vref after reloading
 tvp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-9-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-9-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:31:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] scsi: qla2xxx: UAF of vp->vref_waitq in wake_up() after
  atomic_dec()
- [Medium] scsi: qla2xxx: early break on list_empty() skips remaining
  vports
- [Low] scsi: qla2xxx: Fixes trailer cites unknown commit SHA
  fb6fecddd605
- [Low] scsi: qla2xxx: 12-line vref release and tvp reload duplicated 9
  times
--

commit 3d10f86a441c0c12ef8d718ec46b6f51c9e39d48
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Drop vport vref after reloading tvp
>
> qla24xx_deallocate_vp_id() unlinks a vport on timeout and waits
> until vref_count is zero before qla24xx_vport_delete() reaches
> scsi_host_put(). The vp_list walks wake that waiter and then read
> vp->list. The delete path can free the vport before list_empty()
> or list_next_entry() runs.
>
> Reload tvp while the reference is still held. Decrement and wake
> afterwards, including when the current vport was already unlinked.
>
> Fixes: fb6fecddd605 ("scsi: qla2xxx: Wait out vref_count after deallocate=
 timeout")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes: tag cites commit fb6fecddd605, which does not exist in the
repository and looks like a stale commit id for the earlier unmerged
commit "scsi: qla2xxx: Wait out vref_count after deallocate timeout" in
this series.

Reading vp->list after atomic_dec() and wake_up() was already present in
qla2x00_alert_all_vps() and qla2x00_do_dpc_all_vps() since 85f4829959b3
("scsi: qla2xxx: Re-acquire vport_slock and refresh tvp during vport DPC"),
while the other seven walkers were introduced in commit "scsi: qla2xxx:
Refresh tvp in remaining vp_list walkers" in this series.  Should this be
folded into the earlier patches in the series, or have the Fixes: trailer
updated?

> diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_i=
nit.c
> index 07ae45d3a9f80..cbe0bf6719660 100644
> --- a/drivers/scsi/qla2xxx/qla_init.c
> +++ b/drivers/scsi/qla2xxx/qla_init.c
> @@ -7525,17 +7525,19 @@ qla2x00_quiesce_io(scsi_qla_host_t *vha)
>  				qla2x00_mark_all_devices_lost(vp);
> =20
>  				spin_lock_irqsave(&ha->vport_slock, flags);
> -				/* Reference held under vport_slock keeps vp valid. */
> -				atomic_dec(&vp->vref_count);
> -				wake_up(&vp->vref_waitq);
>  				/*
> -				 * list_del_init() makes a removed successor point
> -				 * at itself. Reload tvp or the safe iterator spins
> -				 * with vport_slock held.
> +				 * Read the list while vref is still held.
> +				 * deallocate waits for vref_count =3D=3D 0, then
> +				 * delete can free this vport.
>  				 */
> -				if (list_empty(&vp->list))
> +				if (list_empty(&vp->list)) {
> +					atomic_dec(&vp->vref_count);
> +					wake_up(&vp->vref_waitq);
>  					break;
> +				}
>  				tvp =3D list_next_entry(vp, list);
> +				atomic_dec(&vp->vref_count);
> +				wake_up(&vp->vref_waitq);
>  			}
>  		}
>  		spin_unlock_irqrestore(&ha->vport_slock, flags);

[Severity: Medium]
Can wake_up(&vp->vref_waitq) after atomic_dec(&vp->vref_count) still
use-after-free vp->vref_waitq?

When qla24xx_deallocate_vp_id() times out, it unlinks vha->list, drops
ha->vport_slock, and waits in wait_event_timeout() on vha->vref_waitq for
vref_count to hit zero.  Neither qla24xx_deallocate_vp_id() nor its callers
(qla24xx_vport_delete() and qla24xx_vport_create()) re-acquire
ha->vport_slock before scsi_host_put(vha->host) frees vp and its embedded
vref_waitq:

CPU0                                  CPU1
qla2x00_quiesce_io()                  qla24xx_vport_delete()
  spin_lock_irqsave(&ha->vport_slock)   qla24xx_deallocate_vp_id()
  list_empty(&vp->list) =3D=3D true           ... (timeout, list_del_init)
  atomic_dec(&vp->vref_count) -> 0        wait_event_timeout(...) =3D=3D tr=
ue
                                          returns
                                        scsi_host_put(vha->host)
                                          /* frees vp and vref_waitq */
  wake_up(&vp->vref_waitq)  <-- use-after-free

Even if CPU1 is already asleep on vref_waitq, autoremove_wake_function()
unlinks its wait entry so finish_wait() skips vref_waitq.lock and can free
vp before __wake_up_common_lock() unlocks vref_waitq.lock.  This affects
all nine modified vp_list walkers as well as qla24xx_report_id_acquisition()
in qla_mbx.c.

Using wait_var_event_timeout()/wait_var_event() with atomic_dec_and_test()
and wake_up_var(&vp->vref_count), or moving the waitqueue onto ha, avoids
dereferencing the freed vport.

> @@ -7632,17 +7634,19 @@ qla2x00_abort_isp_cleanup(scsi_qla_host_t *vha)
>  				qla2x00_mark_all_devices_lost(vp);
> =20
>  				spin_lock_irqsave(&ha->vport_slock, flags);
> -				/* Reference held under vport_slock keeps vp valid. */
> -				atomic_dec(&vp->vref_count);
> -				wake_up(&vp->vref_waitq);
>  				/*
> -				 * list_del_init() makes a removed successor point
> -				 * at itself. Reload tvp or the safe iterator spins
> -				 * with vport_slock held.
> +				 * Read the list while vref is still held.
> +				 * deallocate waits for vref_count =3D=3D 0, then
> +				 * delete can free this vport.
>  				 */
> -				if (list_empty(&vp->list))
> +				if (list_empty(&vp->list)) {
> +					atomic_dec(&vp->vref_count);
> +					wake_up(&vp->vref_waitq);
>  					break;
> +				}
>  				tvp =3D list_next_entry(vp, list);
> +				atomic_dec(&vp->vref_count);
> +				wake_up(&vp->vref_waitq);
>  			}
>  		}
>  		spin_unlock_irqrestore(&ha->vport_slock, flags);

[Severity: Low]
This isn't a bug, but this same 12-line list check, tvp reload,
atomic_dec(), and wake_up() block is duplicated verbatim across nine
vp_list walkers in qla_init.c, qla_mid.c, and qla_os.c.  Extracting a
small inline helper under ha->vport_slock would remove the duplication and
keep future fixes to this protocol in one place.

[ ... ]

> @@ -7885,17 +7891,19 @@ qla2x00_abort_isp(scsi_qla_host_t *vha)
>  				qla2x00_vp_abort_isp(vp);
> =20
>  				spin_lock_irqsave(&ha->vport_slock, flags);
> -				/* Reference held under vport_slock keeps vp valid. */
> -				atomic_dec(&vp->vref_count);
> -				wake_up(&vp->vref_waitq);
>  				/*
> -				 * list_del_init() makes a removed successor point
> -				 * at itself. Reload tvp or the safe iterator spins
> -				 * with vport_slock held.
> +				 * Read the list while vref is still held.
> +				 * deallocate waits for vref_count =3D=3D 0, then
> +				 * delete can free this vport.
>  				 */
> -				if (list_empty(&vp->list))
> +				if (list_empty(&vp->list)) {
> +					atomic_dec(&vp->vref_count);
> +					wake_up(&vp->vref_waitq);
>  					break;
> +				}
>  				tvp =3D list_next_entry(vp, list);
> +				atomic_dec(&vp->vref_count);
> +				wake_up(&vp->vref_waitq);
>  			}
>  		}
>  		spin_unlock_irqrestore(&ha->vport_slock, flags);

[Severity: Medium]
Can breaking out of the loop when list_empty(&vp->list) is true leave the
remaining vports on ha->vp_list unrecovered?

If qla24xx_deallocate_vp_id() times out and unlinks one vport while
ha->vport_slock is dropped, hitting break skips every healthy vport after
it on ha->vp_list.  In qla2x00_abort_isp() and qla82xx_restart_isp(),
those vports never run qla2x00_vp_abort_isp() and stay disabled after an
adapter reset; the other modified walkers similarly drop device-lost
cleanup, async events, or pending DPC work (VP_DPC_NEEDED is already
cleared before the loop in qla2x00_do_dpc_all_vps()).

Since qla24xx_deallocate_vp_id() now waits unconditionally for vref_count
to reach zero, keeping the vport linked on ha->vp_list until vref_count
hits zero (while VPORT_DELETE and delete_progress prevent new walkers from
visiting it) avoids stranding active walkers mid-list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D8
