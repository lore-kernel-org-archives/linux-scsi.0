Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531366;
	b=IJIgoSg3DfO7kRWrdlcy1q/mjd2OxBzCdl9Y+pJLCCN6DdJNOQoNi4aVLgpXjqJ4KTry
	 Dp1ubw8B6VjegHCy1mcc53mvwyTap/D+lJQetJleL2X6pBbwh6TvC8CSqtQAkDkEK22ya
	 fcl5u+rBUlyM3N+3N5FiG1bmrBa77eglCSLaey1/KppWLU8A4xdg1U1sm74rb5lgbEMIL
	 wDH7FAphLfOi32sl+Ks7U6M8OZOsbFkjbN5kqmH4O9yCAw1SDpg3hC1YA53akTxQtBtKp
	 UtBc1OK2l/dZvKb8Ev9//V9QaK+n8Mbmey1xnUkJZnwdQIdcqfRmo8oBrxQOjh2yo5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sw/o80lUhB1939NTipJTOQTCXigfL+KfwqSKFfqVOkc=;
	b=oSNNBzsIMC61UP4PeUDELGC4ktDUPd/khFL0PkX7CsUZnpKp+AuRgjiU5lq0lBMy4KN1
	 jIGN8z/zs2DNqnFD5KJ6ULxmNrIh8fnSUekUDsZuJl4vs7xY/cuSf+EevYO8K9m1WrXFc
	 M06VYC56jCbbVux0lXEzw+fNmry21p1Q9EP5XFb8v3rmtwC97HkJCFXMkyX10VRwbGn/x
	 X2OzqTkXziFJt2oQKS085miW+sRI0bHnN+yKxkTigA2JPYfseOyM183WhgCXDEHakhJiJ
	 N6AHbrOyj+bsKcs8imEX8XlIB03jD0eSLVe2kQal+Y32QL63qTTZFNBQgcoaUQPApMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQZa49It;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A96606A31F;
	Tue, 29 Dec 2026 08:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQZa49It
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00C11F000D9;
	Tue, 29 Dec 2026 08:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531365;
	bh=sw/o80lUhB1939NTipJTOQTCXigfL+KfwqSKFfqVOkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aQZa49ItYEYyKoYgkIUIKTU0NR50LHIQL1OXzb9YyMyh7g/wV/TTxvP7KOGlPpZhj
	 qpA23W6KTgIubEjoPeXBgHzuAK19+UHj6QJKuXttYNcucf6DYLa4fBquFsf8LqvrKM
	 yvjWOi3HPrgRmXprtaqitJVMwKkRVXVuwScbRmaMs7oCMSfJDgoASWHHp7VmeATTnc
	 OD1U+aG4FR2knacanTIAENYCCDZxxwuVv2BgweXn2QFr5qHd9ogbUqZ6TBFK2VbGUA
	 077B5vGzEbPO/+B6g1eVsNdeaikzv1pq6mJG4xJYCoScr3lhzGx8AfFOJpF799UjmL
	 weZIH2i+3sTsA==
Message-ID: <sashiko-outbox-291270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: virtio_scsi: don't use freed virtqueues after a
 failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, linux-scsi@vger.kernel.org, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229074208.2849560-1-wahidzk0091@gmail.com>
References: <20261229074208.2849560-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 08:02:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: virtio_scsi: unlocked del_vqs() and post-unlock
  virtqueue_notify()
--

commit e62a8b2daa8df3e9c43a754eb2cddc29f535034e
Author: Wahid Khan <wahidzk0091@gmail.com>

scsi: virtio_scsi: don't use freed virtqueues after a failed resume

This commit clears the virtqueue pointers in virtscsi_remove_vqs() after
deleting them and adds NULL checks in virtqueue accessors so commands and
events fail with -EIO if a resume fails.  It also skips del_vqs() when
ctrl_vq.vq is already NULL.

> diff --git a/drivers/scsi/virtio_scsi.c b/drivers/scsi/virtio_scsi.c
> index 35731b18c519e..cdbdaa916bc51 100644
> --- a/drivers/scsi/virtio_scsi.c
> +++ b/drivers/scsi/virtio_scsi.c

[ ... ]

> @@ -834,9 +842,23 @@ static void virtscsi_init_vq(struct virtio_scsi_vq *=
virtscsi_vq,
> =20
>  static void virtscsi_remove_vqs(struct virtio_device *vdev)
>  {
> +	struct Scsi_Host *shost =3D virtio_scsi_host(vdev);
> +	struct virtio_scsi *vscsi =3D shost_priv(shost);
> +	int i;
> +
>  	/* Stop all the virtqueues. */
>  	virtio_reset_device(vdev);
> +
> +	/* None are left if this follows a failed resume. */
> +	if (!vscsi->ctrl_vq.vq)
> +		return;
> +
>  	vdev->config->del_vqs(vdev);
> +
> +	vscsi->ctrl_vq.vq =3D NULL;
> +	vscsi->event_vq.vq =3D NULL;
> +	for (i =3D 0; i < vscsi->num_queues; i++)
> +		vscsi->req_vqs[i].vq =3D NULL;
>  }
> =20
>  static int virtscsi_init(struct virtio_device *vdev,

[Severity: Medium]
Can del_vqs() race with concurrent virtqueue users because the vq pointers
are cleared after del_vqs() and without taking each queue's vq_lock?

On kernels built with CONFIG_SUSPEND_FREEZER=3Dn (selectable on PowerPC with
CONFIG_ADB_PMU), pm_suspend() does not freeze userspace or
system_freezable_wq, and virtscsi_freeze() does not cancel event work.  An
in-flight virtscsi_handle_event() item can run concurrently with teardown:

CPU0                                CPU1 (kworker)
virtscsi_freeze()
  virtscsi_remove_vqs()
    virtio_reset_device()
    del_vqs()                       virtscsi_handle_event()
                                      virtscsi_kick_event()
                                        spin_lock(&event_vq.vq_lock)
                                        if (!event_vq.vq) // non-NULL
                                        virtqueue_add_inbuf_cache_clean(...)
                                          <-- use-after-free
    event_vq.vq =3D NULL

In addition, virtscsi_kick_vq() and virtscsi_add_cmd() drop vq->vq_lock
before calling virtqueue_notify(vq->vq), which dereferences its argument
unconditionally.  Reloading vq->vq after unlocking can therefore pass NULL
or a freed virtqueue to virtqueue_notify() even if the pointers were cleared
under vq_lock before del_vqs().

Clearing each vq pointer under its vq_lock before del_vqs() and keeping
vq_lock held across virtqueue_notify() would prevent both the use-after-free
and the NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229074208.2849=
560-1-wahidzk0091@gmail.com?part=3D1
