Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274437;
	b=Z4ldS4CAAWD1JfaHQC7HlLpFKitU3Od/CgCuoWtwGqT5M2RuwcSUgYAe/busD6xz2oW/
	 epbn+krkzBw8j6SONjyYl6rMXsJrOU/XEj90o3xvBKFQbjpC7Wi1roY+JDis+b52PaQEU
	 58jvX1gkLYbNRUQcRRYvo/uZvzljygkUaBnxiIOhnws4+iZq4ln9LnY/Sv+YDZGXsqoAy
	 FnRXG9wEh+ld2160ZQnF96dArmjfdyEKt+86sLjOpt43EjtpRZz94yqENr5NixCgvWA9z
	 YsUkZVbNxrHDDwFpyLiDXjnwbgk0AtMTs5wnXxnMlngP4JnLDMAcX5+pCOukYIpMmQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jthj1xhOksvR1XnS+Nfu6nd3G+NoigL1GEcEkdJbBMA=;
	b=3VyBwa/5HLTw2TFM45ZILCnrsU5fHfHVbTaaKGbXmG6k7oKkSbdl7VhByKVWnEQPh7Fb
	 Eg7IpILr+8QDBSdjBJmv8ZeelJxa4YlzKE5U+AI5WgOC3LVcaGnqZFAAEBWcIewaaxtFU
	 POHJSkysK+4GIIwM/xFGp1leZgI+ECb9va5R4dmAXW2iCdIGDFwPkf2K6XbQgEY0aN67q
	 6s043x+FBgHAEC2IlDbtXYwDnOrKfGRr1qaVbX3LlRW1HjhV53Q3DX1H+nF/okN7Tpnzs
	 vUnIBMlFXAoIUsMFhynnjlCO5PN9Gz+2m/OtUqelpGPw2LXAXHvQSCYmhJukwt5i/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy8uFqCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E50606A31A;
	Sat, 26 Dec 2026 08:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy8uFqCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5A01F000D9;
	Sat, 26 Dec 2026 08:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274437;
	bh=Jthj1xhOksvR1XnS+Nfu6nd3G+NoigL1GEcEkdJbBMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iy8uFqCV93IS61C4gDy/aTCLnl8MFtSZlmmNdiiFqqmqket8DZjf1/DTaqdBvoMT4
	 JE/hgXQHIHB6HAF9kaPK2zyw09BP5+KaPtW7SxAvuIOo/XnsJjdSoK15Hu8RLjjE4x
	 +BidGthpWH8s/z482sjZUUBvNJR+dJ7j3CQFMmDftmtLQed/qrgcB6aaNhJvIKRL5L
	 Ebsd7bLvO8DQVLqUKXQLxOcqfvQrIJbaQdG+7swdr7pigiHRDdcpf2ogL6xxTAHoc8
	 u2soE1eghhGUk+1y7m0lATod6uBjS6qVeLF+bxV6cf2sSvCpfT7qQ18vandmWNCO/O
	 9NkDVTDblUl4Q==
Message-ID: <sashiko-outbox-288764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-9-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-9-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:40:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: core: mcq_set_irq_state() lacks serialization and
  locking docs
--

commit 85d09c583084bddb8722a7ef56062dd500c28982
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: core: add mcq_set_irq_state variant op

This commit adds the mcq_set_irq_state() callback to struct
ufs_hba_variant_ops so host drivers can disable per-queue MCQ interrupts
in ufshcd_hba_stop() and the ufshcd_init() error path, and re-enable them
in ufshcd_config_mcq() after queue setup.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index fe1719826a3d1..ed9b748fb558d 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -5217,6 +5217,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
>  	int err;
> =20
>  	ufshcd_disable_irq(hba);
> +	ufshcd_mcq_vops_set_irq_state(hba, false);
>  	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
>  	err =3D ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
>  					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
> @@ -9502,6 +9503,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
> =20
>  	ufshcd_mcq_make_queues_operational(hba);
>  	ufshcd_mcq_config_mac(hba, hba->nutrs);
> +	if (hba->mcq_esi_enabled)
> +		ufshcd_mcq_vops_set_irq_state(hba, true);
> =20
>  	dev_info(hba->dev, "MCQ configured, nr_queues=3D%d, io_queues=3D%d, rea=
d_queue=3D%d, poll_queues=3D%d, queue_depth=3D%d\n",
>  		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],

[ ... ]

> diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
> index c0eb338453605..f94fe6a1c20a1 100644
> --- a/include/ufs/ufshcd.h
> +++ b/include/ufs/ufshcd.h
> @@ -421,6 +421,10 @@ struct ufshcd_tx_eq_params {
>   * @op_runtime_config: called to config Operation and runtime regs Point=
ers
>   * @get_outstanding_cqs: called to get outstanding completion queues
>   * @config_esi: called to config Event Specific Interrupt
> + * @mcq_set_irq_state: called from sleepable process context without spi=
nlocks
> + *	to enable or disable host-managed MCQ interrupts around controller st=
op,
> + *	probe teardown, and MCQ queue setup. Must be idempotent and safe to c=
all
> + *	before @config_esi.
>   * @config_scsi_dev: called to configure SCSI device parameters
>   * @freq_to_gear_speed: called to map clock frequency to the max support=
ed gear speed
>   * @apply_tx_eqtr_settings: called to apply settings for TX Equalization

[Severity: Medium]
Can concurrent callers of ufshcd_hba_stop() and ufshcd_config_mcq() race on
mcq_set_irq_state()?

During runtime PM, ufshcd_wl_runtime_resume() runs without hba->host_sem.
While it is active, ufshcd_err_handler() sees ufshcd_in_wl_rpm_callback()
return true, also skips hba->host_sem, and invokes ufshcd_link_recovery() ->
ufshcd_host_reset_and_restore():

CPU0                                  CPU1
ufshcd_wl_runtime_resume()            ufshcd_err_handler()
  ...                                   ufshcd_link_recovery()
  ufshcd_host_reset_and_restore()         ufshcd_host_reset_and_restore()
    ...                                     ufshcd_hba_stop()
    ufshcd_config_mcq()
      mcq_set_irq_state(true)
                                              mcq_set_irq_state(false)
                                                <-- MCQ IRQs disabled

Reordering the callbacks like this can leave per-queue MCQ interrupts
disabled after reset, wedging completions until timeout, or re-enable them
while HCE is 0.  A similar overlap can occur in ufshcd_remove(), which calls
ufshcd_hba_stop() before ufshcd_hba_exit() destroys hba->eh_wq.

The kernel-doc for @mcq_set_irq_state also does not state that the core may
invoke the callback concurrently.  Host drivers that implement idempotency
with an unlocked boolean flag, like ufshcd_enable_irq()/ufshcd_disable_irq(=
),
would then risk unbalanced enable_irq()/disable_irq() calls.

Serializing mcq_set_irq_state() transitions in the core, or documenting that
host drivers must serialize concurrent invocations themselves, would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D9
