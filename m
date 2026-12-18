Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581759;
	b=cqtrTPUfsKbjgZZZ+qhyfbtzq+7KkA9rNsa6PLUQtwV1h/0nmciJDK4OwcO4Tj6Ivz+y
	 Yx3gzmMkq6jLzWAsW5fmT6KGPklZPuNMhB9+thAKFnJkg82blsPNo1LIqZHM1ilKRuZg3
	 YQFecjSI7wpSJhLx7xOWYPl17iC2uwV3spQaco/K9dWxUBhfDHWVSZrVKUBavRtn3gOyh
	 W/805lX8zlwT3mNF9346lSm9FlQVqt2/b2TGI/Abj3NEvE0MNLThS3DUZfAmWRQ9pAyeZ
	 OxVYfMwIblz7NrYv4x00Y4jijb9StDjtMT+YmmJroU1/l7cijoqkRYuK+E/oJCkdl1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L4MkaMUE6d6KRWQAp45j+5CypmnIg/dUn08wUhvqGVw=;
	b=Gu/v6FyvEaul0asBZjAmnSZXYB/vhb3gONbhDC1vGeKxdqMhvLEZlvFfTzmgS8MVIRjQ
	 Ei3+7uhcr3sWQj34ugA7CibvvVy1/AAJsNS49RMxSCwO2fUwh+T0He9ORtGbU1wUmjfcP
	 NGjEEVj0ooLDFqpOAd26qFIrwMvhJ70WGM44gqj3iYxSJGzOdz5K+WCg1DTlN7t4qFuoO
	 m78YR3THT7X87SAGTds5sieL1eYe2D9/sU+IDloHKTmqjKc5SlqjA/BaJ8dLU8qnnA10q
	 cZonA5KlvUSEoFi+MsQIKXPziUVT6f9Ggs8TNZCX+XQlfoc0Sq6FURrJ/qtyV+V65xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2VCZ2BB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0CB606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 08:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2VCZ2BB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D8E1F000DA;
	Fri, 18 Dec 2026 08:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581759;
	bh=L4MkaMUE6d6KRWQAp45j+5CypmnIg/dUn08wUhvqGVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W2VCZ2BBsvmTA7xsuHSbQpBl2ULrr7t1N++R2lD75BHAaZToKsET/blTVzR1Orz3B
	 D3dj8g/tykVBsm6YqZMEdtmzDUKHK7uw2uzRKN46Uzw+BUqJKUoxX1mPAhQKL9Hdh6
	 zCiDDmkXeRz0R7fgO8IAgPM1O96Q7U/Ob4Cn0a2u2zEMWzFbpOfIeZlWKVYobauIYJ
	 gCnUqrjXf9dlMAfFmor/0P4MYTVIHCPmO8C4oGk5jpJ7NIjF0rBAq4lzeI9GwmHhil
	 BWRjFEdglR84J/10IFrWB2sDm8HvZE59zgPetVLPa0jNg43p22Zl6oS7lLc9I5QLmh
	 y2l1/AYu2Q3jA==
Message-ID: <sashiko-outbox-276976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: fnic: Free request tables when SCSI
 initialization fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179758078377.15012.15506324165150740975@stu.xidian.edu.cn>
References: <179758078377.15012.15506324165150740975@stu.xidian.edu.cn>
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
Date: Fri, 18 Dec 2026 08:15:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: fnic: fnic_scsi_drv_init() frees io_req_table before
  fnic_free_intr()
- [Medium] scsi: fnic: io_req_table freed before fnic_free_intr() on
  init error
--

commit fe8daaebaa087e4179960af1d29cb3b404b79aa3
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

scsi: fnic: Free request tables when SCSI initialization fails

This patch frees the per-queue io_req_table allocations in
fnic_scsi_drv_init() when scsi_add_host() or mempool_create_slab_pool()
fails.

> diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
> index 10c2de7460cd8..f26cf536a8410 100644
> --- a/drivers/scsi/fnic/fnic_main.c
> +++ b/drivers/scsi/fnic/fnic_main.c

[ ... ]

> @@ -688,10 +688,15 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
>  	fnic->io_req_pool =3D mempool_create_slab_pool(2, fnic_io_req_cache);
>  	if (!fnic->io_req_pool) {
>  		scsi_remove_host(fnic->host);
> -		return -ENOMEM;
> +		err =3D -ENOMEM;
> +		goto free_ioreq_tables;
>  	}
> =20
>  	return 0;
> +
> +free_ioreq_tables:
> +	fnic_free_ioreq_tables_mq(fnic);
> +	return err;
>  }

[Severity: Medium]
Can freeing sw_copy_wq[].io_req_table here cause a use-after-free in
fnic_isr_legacy()?

fnic_probe() enables hw_copy_wq and registers fnic_isr_legacy() with
IRQF_SHARED via fnic_request_intr() before calling fnic_scsi_drv_init().
On error, fnic_free_ioreq_tables_mq() frees io_req_table without NULLing
the pointers before fnic_probe() reaches fnic_free_intr().

In legacy INTx mode, a shared interrupt can invoke fnic_isr_legacy() even
while fnic interrupts are masked, because it checks legacy_pba directly.
If a link notification posts a FCPIO_RESET onto hw_copy_wq[0] via
fnic_handle_link() -> fnic_fdls_disc_start() -> fnic_fcpio_reset(), the
completion can run after io_req_table is freed:

CPU0                              CPU1
fnic_probe()
  fnic_request_intr()
  fnic_scsi_drv_init()
    scsi_add_host()
    mempool_create_slab_pool()
      fails (-ENOMEM)
    scsi_remove_host()
    fnic_free_ioreq_tables_mq()
      kfree(sw_copy_wq[0].io_req_table)
                                  <hardirq> fnic_isr_legacy()
                                    fnic_wq_copy_cmpl_handler()
                                      ...
                                        fnic_cleanup_io()
                                          sw_copy_wq[0].io_req_table[...]
                                            <-- use-after-free
  fnic_free_intr()

If the freed slab memory is poisoned or reallocated, fnic_cleanup_io()
reads a bogus io_req pointer and dereferences io_req->sc in hardirq
context, causing an oops or panic.  Freeing io_req_table after
fnic_free_intr() in fnic_probe() (matching fnic_remove()) and setting the
pointers to NULL would avoid this window.

[Severity: Medium]
Does freeing io_req_table before fnic_free_intr() also race with
CONFIG_DEBUG_SHIRQ when a FCPIO_RESET completion is pending?

Because scsi_add_host() exposes the FC host sysfs attributes before
mempool_create_slab_pool() runs, a write to issue_lip can queue a
FCPIO_RESET via fnic_issue_fc_host_lip() -> fnic_fw_reset_handler() onto
the already-enabled hw_copy_wq[0].  When mempool_create_slab_pool() then
fails, fnic_free_ioreq_tables_mq() frees io_req_table without disabling
hw_copy_wq or draining completion queues.

When fnic_probe() unwinds to fnic_free_intr(), free_irq() under
CONFIG_DEBUG_SHIRQ deterministically invokes fnic_isr_legacy().  With the
FCPIO_RESET_CMPL pending in legacy_pba, it reaches fnic_cleanup_io() and
reads the freed sw_copy_wq[0].io_req_table[fnic->fnic_max_tag_id].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179758078377.15012.=
15506324165150740975@stu.xidian.edu.cn?part=3D1
