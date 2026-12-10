Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916731;
	b=EXjH2pCoq/GxAGsUeIIdm2TPDUvYc52ptgZ/DwlC5HZOxRnazILOwpyZcBFDjoSVeQF2
	 ZN8AhkPitJVwpjZh/ODJ06K8D4J99vO4j1by2WOY0s8D9fbTFySgIQV1pz921wxvv5Hlw
	 tRKwpyf2ZZukumMBinhjfGIitI3A5ll8qndQiRoMgswYowxg0lh+FhHs8w0o+Owj1/Vql
	 tmr2ygpWMUU1FsPI3/y8NaACFOY1Z7x7MENXAHVInN0E0SBGpjrn9APu1g9+i8C16veLR
	 6AbQSjATnoLZI9zakBkug5qg6p9yxrM28U78f5AImPbtJI7rYX4lAhk+90Sg4rlI7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dW3E5BcKvm74lrwfDTt9c13NrNbGRjHa2ILAI8+7ynU=;
	b=ztwT9v45lkWAFStE2mgRR9T1woWYqFN1woGczxijN/Bx/RPJ2gi+mejnoNbSbdTCWQFX
	 v8d4fMpqqqmabuEmzp/pQ8SX+6tqEcUj6fPTWfcqixR7b02boN9kzUyobN0H4Ddzqt9Na
	 DWc6y4XKvyItfXvwBVy4nje0ID61GTOWbdFKWaQc3IBnO/nG1JDCB1iqqxTE//8W8HYZ8
	 2H5TuMI6wn+LURvMYoP3HdB1u8WeE3ZT8uQ5bGBHepMtEVRzybBlb4EmO23peU1s1sd0P
	 l8HPEWIXR/KVzADWW0oAKHv+qrKHtlSQOKFh0UbgbCYLdaPq5ubWw8GuwS1Mb4WTdWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSccAZod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E81606A329
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSccAZod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5A51F0092B;
	Thu, 10 Dec 2026 15:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916731;
	bh=dW3E5BcKvm74lrwfDTt9c13NrNbGRjHa2ILAI8+7ynU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QSccAZodh7u25n9ibdhq1hcN0nxiDImoFzvCu7j1UtHgojwP7LLL2D63+dw8dhCqP
	 8e1TNkKC7gOSLig034LUFdrSmwIUwCAMmeBDD7JqossuYNbOAG7GHB7vs7MpkS7Du8
	 Ln6WXy3FiQ7QnNhMVb+R+Kc2z8O9mLXB4NgYUeig4YCRjFwm6vIA2Kog3YS82hFuXj
	 oxU4ArU5LYqO/oZGBHt4e64srWEhmi5QGkfASUmd+gL+Q+qmCxbwDGcchdx+/VY11D
	 VJgfvq5xbGjeoqb7RSaip6WTLE9Vqbpmi+58qJUNNO73irc5ysPAVROAF30UuMeC3W
	 3yq4IqYu3Rnpw==
Message-ID: <sashiko-outbox-261458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] scsi: qla2xxx: Wait out vref_count after
 deallocate timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-3-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-3-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:32:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: qla2xxx: unbounded wait_event() in
  qla24xx_deallocate_vp_id() hangs
- [High] scsi: qla2xxx: deadlock in qla24xx_deallocate_vp_id() on leaked
  vref_count
- [Medium] scsi: qla2xxx: vref_waitq UAF after wait_event in
  qla24xx_deallocate_vp_id()
--

commit 9af4a05809876b93bf0e70dca6b13d9b06fa43e2
Author: Nilesh Javali <njavali@marvell.com>

scsi: qla2xxx: Wait out vref_count after deallocate timeout

After the 10-second deallocate timeout unlinks a vport, this patch drops
vport_lock and waits on vref_waitq until vref_count reaches zero before
returning.  It also adds wake_up(&vp->vref_waitq) to the remaining
vref_count decrement paths.

> diff --git a/drivers/scsi/qla2xxx/qla_mid.c b/drivers/scsi/qla2xxx/qla_mi=
d.c
> index 65dcfc1b04ef9..3c8b43aac31f7 100644
> --- a/drivers/scsi/qla2xxx/qla_mid.c
> +++ b/drivers/scsi/qla2xxx/qla_mid.c
> @@ -97,6 +97,27 @@ qla24xx_deallocate_vp_id(scsi_qla_host_t *vha)
>  		list_del_init(&vha->list);
>  		qla_update_vp_map(vha, RESET_VP_IDX);
>  		spin_unlock_irqrestore(&ha->vport_slock, flags);
> +		/*
> +		 * vref_count does not pin the Scsi_Host. An in-flight
> +		 * walker may still be in qla2x00_do_dpc_vp() or
> +		 * qla2x00_async_event() and will touch vha after it
> +		 * re-locks. Those paths take vport_slock and already
> +		 * drop it around the work window, so dropping
> +		 * vport_lock here only avoids sleep-under-mutex.
> +		 * scsi_host_put() is only safe once every holder has
> +		 * dropped the count.
> +		 */
> +		mutex_unlock(&ha->vport_lock);
> +		if (!wait_event_timeout(vha->vref_waitq,
> +					atomic_read(&vha->vref_count) =3D=3D 0,
> +					10 * HZ)) {
> +			ql_log(ql_log_warn, vha, 0xfffa,
> +			       "vref_count=3D%u still held after extra wait\n",
> +			       atomic_read(&vha->vref_count));
> +			wait_event(vha->vref_waitq,
> +				   atomic_read(&vha->vref_count) =3D=3D 0);
> +		}

[Severity: High]
Can this unbounded wait_event() on exact equality
atomic_read(&vha->vref_count) =3D=3D 0 hang permanently if vref_count
underflows below zero?

qla26xx_marker() allocates an async SRB via qla2xxx_get_qpair_sp(), which
does not increment vha->vref_count, yet releases it through
qla2x00_sp_release() -> qla2x00_rel_sp() -> QLA_VHA_MARK_NOT_BUSY().

Once vha is unlinked with delete_progress set, a negative vref_count can
never reach zero, wedging vport deletion and driver teardown in
uninterruptible sleep.

Also, ql_log() formats the signed int from atomic_read(&vha->vref_count)
with %u instead of %d, which logs negative underflows as 4294967295.

[Severity: High]
Can this unbounded wait_event() also deadlock driver unload when a vport
has queued work items on vha->work_list?

qla2x00_remove_one() sets UNLOADING on base_vha->dpc_flags before calling
qla2x00_delete_all_vps().  qla2x00_alloc_work() checks UNLOADING only on
vha->dpc_flags and increments vref_count, while qla2x00_iocb_work_fn()
returns early on base_vha UNLOADING without draining vha->work_list.

Those abandoned work items leave vha->vref_count permanently non-zero, so
qla24xx_deallocate_vp_id() blocks forever during rmmod, PCI unbind, or
PCI error teardown.

> +		mutex_lock(&ha->vport_lock);
>  	}

[Severity: Medium]
Can scsi_host_put() free vha while a vp_list walker is still calling
wake_up(&vp->vref_waitq) on it?

CPU0 (qla2x00_quiesce_io)          CPU1 (qla24xx_vport_create)
spin_lock_irqsave(&vport_slock)
atomic_dec(&vp->vref_count) // -> 0
                                   qla24xx_deallocate_vp_id()
                                     wait_event_timeout(...) // sees 0
                                     mutex_lock(&ha->vport_lock)
                                     return
                                   scsi_host_put(vha->host) // frees vha
wake_up(&vp->vref_waitq)  <-- use-after-free
spin_unlock_irqrestore(&vport_slock)

The timeout path returns without taking ha->vport_slock after wait_event*()
sees vref_count =3D=3D 0.  Even if CPU1 sleeps on vref_waitq, finish_wait()
skips vref_waitq.lock once autoremove_wake_function() dequeues the entry,
letting scsi_host_put() free vha while wake_up() holds vp->vref_waitq.lock.

Commit "scsi: qla2xxx: Drop vport vref after reloading tvp" later moves
list_empty(&vp->list) before atomic_dec(), resolving the vp->list access,
but the vp->vref_waitq use-after-free remains.

Acquiring and releasing ha->vport_slock after wait_event*() returns (or
using a non-embedded waitqueue such as wait_var_event() and wake_up_var())
would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D2
