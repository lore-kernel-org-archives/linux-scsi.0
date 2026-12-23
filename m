Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003494;
	b=vMuWdAHel0awAXtYp1/QTxhbsn08ybt0MlgEZiPrMVRIGE0MSkW5HhTsP9AnKs4vbAWE
	 5LPSNFB2eYqeTzD+goUqcfFNS3+vyUbo16z40Nj+8oU9EUQSzgchOsqytCOjxNWfdadXx
	 B2BolaSXTzJMF56daBy7NBIqFtIgF0ivvPQTYtXxyCGyLCmCBmQXjA4tG5aDCVUolwSkm
	 FlI+6WDchQNKyqAoG+49aNVmDBi895GaO+QmgzBQvr1r7CoyyRQ+gB1XMpRBSNPkpjijt
	 KWWwWcYL/4O2uhQAib8IlbJ5q7ZJpd6u2CGFuvwKal/8bF/I3P3d52qszo20MHfBvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EbtQoa60Ir1j7FjoMbQed6OOAWhfsLLaMxOA7JO/MUc=;
	b=yNXkdYGDusZR83b5owXP8kje7Occc0jpFk2VK2wVVrTHpl/SdzWtTgvjRO2XEkZZnvkG
	 sJlaL/f9zh9iwoEpwT3ftVravdWQafhLTk2Pb3exgKvAoPM7k8wSXcZLBH8UdSlrQv1LE
	 OgcotKLNaHQlXUJJf/rnVKQ9/kYLBrlQsxxDWR7H2beuhphAjGdxcPwOgm8YXi1Se9pOm
	 pPpVrJqJpjdUQ1N44l1gh84faMyMitkTVan/2uB7Hrj3ho5YMfZvB1TVd8LWXk2UJqQMS
	 vIaXNdY1vVuJHSivr+POXgZBZB0Xyfp5xz+PTHsQKSNyvRW0S5oI0bXA74XxCQe9f/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFhruiQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8F8606A31A;
	Wed, 23 Dec 2026 05:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFhruiQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725311F000D9;
	Wed, 23 Dec 2026 05:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003493;
	bh=EbtQoa60Ir1j7FjoMbQed6OOAWhfsLLaMxOA7JO/MUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VFhruiQF7ApWnViZqjtxQ39/gVtYDKqUff0QZLllQGJSsQyos/Ym6kbdWSuwIOcjB
	 8y66MuDNO4o1B5YimpUIE1fHyr9/+h7A9B6VFLZ+9gb+83hJ5XxwtI9kHVv3+R8+1j
	 zQdXB6Z9izGGl2+wnfuYc/OkTEMIKYTFZfxNaa85ioOrPHRrhi7M3B1uDRPMgMz90x
	 d/Imur5D+buzBdKvQgQnKOJmSJBi/8dKqBCAURXtkcJsoUxm3OZus3RJQ1+YKoVMZl
	 x/4fbGcSCar6C1qSAsroccTW3W7Vrr07HgHan2lnrxxCAg+yUD0zDTCt1YH9oHVYKX
	 7vSCLRvZK67lA==
Message-ID: <sashiko-outbox-285564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: tcmu: defer ring free on configure
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261223051210.505-1-luob87709@gmail.com>
References: <20261223051210.505-1-luob87709@gmail.com>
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
Date: Wed, 23 Dec 2026 05:24:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: target: tcmu: deferred data_bitmap free breaks configfs
  parameter updates
- [Medium] scsi: target: tcmu: concurrent enable races on kref check and
  buffer free
- [Low] scsi: target: tcmu: Fixes trailer cites wrong introducing commit
--

commit 402edcbe2d78671b95570fdf88ee8b8f646d5549
Author: Bin Luo <luob87709@gmail.com>

> scsi: target: tcmu: defer ring free on configure failure
>
> In tcmu_configure_device(), uio_register_device() exposes the UIO device
> before tcmu_send_dev_add_event() waits for userspace to handle
> TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
> this window, taking a reference on udev->kref via tcmu_vma_mapped().
>
> If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
> the UIO device and falls through to err_register, immediately calling
> vfree(udev->mb_addr) and freeing udev->data_bitmap and info->name even
> though an active VMA still holds udev->kref. Unregistering UIO does not
> revoke existing VMAs, so a subsequent page fault in tcmu_vma_fault()
> calls vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
> get_page(NULL). In addition, skipping tcmu_release() after UIO
> unregistration leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.
>
> Unregister the UIO device before dropping the configure reference, clear
> udev->inode and TCMU_DEV_BIT_OPEN, and defer freeing mb_addr,
> data_bitmap, and info->name when kref_read(&udev->kref) > 1 so active
> VMAs remain valid until unmapped (cleaned up by tcmu_dev_kref_release()
> or on a subsequent enable). On re-entry to tcmu_configure_device(),
> return -EBUSY while a VMA still holds a reference and release any
> leftover buffers once the mapping is gone. Also serialize
> bitmap_free(udev->data_bitmap) under udev->cmdr_lock in err_vzalloc.
>
> Fixes: c22adc0b0cbe ("tcmu: fix crash when removing the tcmu device")
> Cc: stable@vger.kernel.org
> Signed-off-by: bin luo <luob87709@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit c22adc0b0cbe ("tcmu:
fix crash when removing the tcmu device") moved teardown into
tcmu_dev_kref_release() and nulled udev->mb_addr on err_register, whereas
tcmu_configure_device() has exposed the UIO device before sending
TCMU_CMD_ADDED_DEVICE and unconditionally vfree'd udev->mb_addr on
err_netlink since the driver was added.  Should this be:

  Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")

> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_co=
re_user.c
> index 481b16f3e61eb..cd51cdf28bd6f 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -2214,6 +2214,25 @@ static int tcmu_configure_device(struct se_device =
*dev)
>  	size_t data_size;
>  	int ret =3D 0;
> =20
> +	/*
> +	 * If a previous configure attempt failed while userspace still held a
> +	 * mapping, defer re-enabling until all VMAs have been released.
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		return -EBUSY;
> +
> +	/*
> +	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
> +	 * before freeing buffers kept alive from a prior failed configure.
> +	 */
> +	smp_acquire__after_ctrl_dep();
> +	vfree(udev->mb_addr);
> +	udev->mb_addr =3D NULL;
> +	mutex_lock(&udev->cmdr_lock);
> +	bitmap_free(udev->data_bitmap);
> +	udev->data_bitmap =3D NULL;
> +	mutex_unlock(&udev->cmdr_lock);

[Severity: Medium]
Can concurrent enable writes race here and free a live udev->mb_addr or
double-free it?

configfs only holds a per-fd buffer->mutex and a shared
down_read(&frag->frag_sem), and target_configure_device() checks
DF_CONFIGURED without locking and sets it only after configure_device()
returns.  Two threads writing to the enable attribute via separate open
descriptors can enter tcmu_configure_device() concurrently while
udev->kref is still 1:

CPU0                              CPU1
tcmu_configure_device()
  udev->mb_addr =3D vzalloc(...)
                                  tcmu_configure_device()
                                    kref_read(&udev->kref) =3D=3D 1
                                    vfree(udev->mb_addr)
                                    udev->mb_addr =3D NULL
  mb->version =3D ...               <-- use-after-free

The same lack of serialization also allows two retries after a deferred
err_netlink to double-free udev->mb_addr, or a concurrent enable to race
with err_netlink once kref_put() drops udev->kref back to 1 before
err_register frees the buffers.

[ ... ]

> @@ -2306,14 +2325,28 @@ static int tcmu_configure_device(struct se_device=
 *dev)
>  	return 0;
> =20
>  err_netlink:
> -	kref_put(&udev->kref, tcmu_dev_kref_release);
>  	uio_unregister_device(&udev->uio_info);
> +	mutex_lock(&udev->cmdr_lock);
> +	udev->inode =3D NULL;
> +	mutex_unlock(&udev->cmdr_lock);
> +	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> +	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	/*
> +	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
> +	 * Keep the ring buffer and metadata alive until the last VMA closes
> +	 * (freed via tcmu_dev_kref_release() or on a subsequent configure).
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		return ret;
> +	smp_acquire__after_ctrl_dep();
>  err_register:
>  	vfree(udev->mb_addr);
>  	udev->mb_addr =3D NULL;
>  err_vzalloc:
> +	mutex_lock(&udev->cmdr_lock);
>  	bitmap_free(udev->data_bitmap);
>  	udev->data_bitmap =3D NULL;
> +	mutex_unlock(&udev->cmdr_lock);
>  err_bitmap_alloc:
>  	kfree(info->name);
>  	info->name =3D NULL;

[Severity: Medium]
Does returning early here leave udev->data_bitmap non-NULL and block
subsequent configfs parameter updates on the unconfigured device?

When userspace later unmaps the VMA, tcmu_vma_close() drops udev->kref
from 2 back to 1 (the tcmu_alloc_device() reference), so
tcmu_dev_kref_release() does not run and udev->data_bitmap remains set.
tcmu_set_max_blocks_param(), tcmu_set_data_pages_per_blk(), and
tcmu_set_cmd_ring_size() all check if (udev->data_bitmap) and will return
-EINVAL even after all VMAs close.

Since active VMA callbacks never access udev->data_bitmap or info->name,
only vfree(udev->mb_addr) needs to be deferred when
kref_read(&udev->kref) > 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223051210.505-=
1-luob87709@gmail.com?part=3D1
