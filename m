Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916796;
	b=ciRgZ+zXYlTsbv3VJQOTk9cZUiNJjD9wg21KjN2KgoKx4CkUk5nwvAjKI8u26nSmnpdE
	 p8M5ngRltPF3EzR5AVmboW7u91wze287nS56Ts0IL/99VORIx0/OdPnGbmAZ6Gy/emXdE
	 kHomhOHd7tdoQeefiISU583GxAYuj375wPZ/nDzVOuag2Fsc0kyhAbdyQ4j9tDILGfBIz
	 CM+a67saVVTIjbTdxBg0dz4WqgUsGb9u6QaxerU+uNdYsDDevQHQRWxTlw859e6SnN50d
	 TWefVGz8Pw0JheL6Plvw0Ia2uK9bNytvWcw+Abx5XRxtK/uG5or95UM0i6vF7KbdHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pl5EparjFDRA+cYmKHznfsT3uollPUwjLOusnGndE7g=;
	b=ZP3N1eVMUYfzjaNkeysr/g7I7VEAFNYmxMFIfxQZQkH7yrRk9SZNv3vAU23Uznadqp+u
	 yMl2Rw2XtzP6yf1HcaKmShormtG7PV8jf+bJJ5fZ6oU9pD1pa4jfmeAPtwIVfBUoEB8er
	 8q1P7StHUXM45MGfUn36Wf2df+oFMHJ8W1H4hYClVAT5oUT+mncjtWn1ADYqRa5vrIAyx
	 OsbRbST0cwt0Wea+Dn2AQT/4tIrADSTovycMkZtz49TV9rhSFHE4Q4MmwIx2IFGG7rGHm
	 QreZ+1ro5g6+7dFgfeVZ8Dlw9wbLZnC3Yo2LH2g0WGVmoFJNYGtK7BOS6qwwEYTYahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9zXUQI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F4B606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9zXUQI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B141F00A06;
	Thu, 10 Dec 2026 15:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916796;
	bh=Pl5EparjFDRA+cYmKHznfsT3uollPUwjLOusnGndE7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9zXUQI5SgD8rgCs1dtkQjwlm/n7SyYbNZs6dmU5nadWCloot0doOZXtGwJyoI2w7
	 SeX+TdI2+dVQC0Or4o18dNpwPmshzuT0f4jcxIchZY+OtT+umpy+SkKsm9ui54VNLj
	 7wXV+ocbWQsO+iM6Zia/PevZJ7bj61J1G2N2G0Cmzmw7R2LX8KUn27jBbiYDyfZL2i
	 gV2IL5A6Tt4THV+6MM67PT8iLuTtMElwafVAZfB/Vdu5sIQsgV0+qCjNnKuR0nOajc
	 NA5D4x1tgyaOJRlxD51jwNYASj0rMD1t1SYDDhU/LCoypG6oEWVvuI7m5hxVDa/9ah
	 CbswvaTfpP9uQ==
Message-ID: <sashiko-outbox-261469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] scsi: qla2xxx: Clear FCF_ASYNC_ACTIVE when GNL is
 skipped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-4-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-4-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:33:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: qla2xxx: unlocked fcport->flags update in
  qla24xx_async_gnl()
- [Low] scsi: qla2xxx: Fixes trailer cites unknown commit SHA
  aef96223c40f
--

commit 82ffe9abf23bd4f8e0ac0ebfd85cba394857647a
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Clear FCF_ASYNC_ACTIVE when GNL is skipped
>
> qla24xx_post_gnl_work() sets FCF_ASYNC_ACTIVE before the work item
> runs qla24xx_async_gnl(). If another command already owns
> FCF_ASYNC_SENT, returning QLA_SUCCESS skips done and never queues
> the port on vha->gnl.fcports. The other completion clears
> FCF_ASYNC_SENT only, so FCF_ASYNC_ACTIVE stays set.
> qla24xx_fcport_handle_login() and qla2x00_relogin() then defer
> login indefinitely.
>
> Drop the lock and goto done, which clears FCF_ASYNC_ACTIVE. Leave
> the vha->gnl.sent path alone; that port is already queued and GNL
> completion clears both flags.
>
> Cc: stable@vger.kernel.org
> Fixes: aef96223c40f ("scsi: qla2xxx: Fix double addition of fcport to gnl=
.fcport list")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes tag references an unknown commit SHA.  Should this be:

  Fixes: ce95a64f06d0 ("scsi: qla2xxx: Fix double addition of fcport to gnl=
.fcport list")

> diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_i=
nit.c
> index d714753b76908..6bc4f415947be 100644
> --- a/drivers/scsi/qla2xxx/qla_init.c
> +++ b/drivers/scsi/qla2xxx/qla_init.c
> @@ -1167,7 +1167,7 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, fc=
_port_t *fcport)
>  	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
>  	if (fcport->flags & FCF_ASYNC_SENT) {
>  		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
> -		return QLA_SUCCESS;
> +		goto done;
>  	}
>  	fcport->flags |=3D FCF_ASYNC_SENT;
>  	qla2x00_set_fcport_disc_state(fcport, DSC_GNL);

[Severity: Medium]
Can jumping to done after dropping sess_lock race on fcport->flags with
the in-flight command's completion?

fcport->flags is a plain non-atomic uint32_t, and the done label clears
FCF_ASYNC_ACTIVE without holding vha->hw->tgt.sess_lock.  Because
FCF_ASYNC_SENT is set on this path, another command can complete in
interrupt context at the same time:

CPU0                                    CPU1
qla24xx_async_gnl()
  spin_lock_irqsave(&sess_lock)
  fcport->flags & FCF_ASYNC_SENT
  spin_unlock_irqrestore(&sess_lock)
  done:
  load fcport->flags (SENT|ACTIVE)
                                        qla2x00_async_nack_sp_done()
                                          spin_lock_irqsave(&sess_lock)
                                          fcport->flags &=3D ~FCF_ASYNC_SENT
                                          spin_unlock_irqrestore(&sess_lock)
  store fcport->flags &=3D ~ACTIVE  <-- resurrects FCF_ASYNC_SENT

Writing back the stale value leaves FCF_ASYNC_SENT permanently set with
no command in flight, wedging login and relogin for that fcport.  If
qla24xx_async_gnl_sp_done() completes and queues follow-up work before
done runs, this can also clear FCF_ASYNC_ACTIVE for the new work item.

Clearing FCF_ASYNC_ACTIVE before spin_unlock_irqrestore() avoids this
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D3
