Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231128;
	b=wrqPCDFHdz2lAjiAa+2SalGGiKyzXkU6MgZMfwlDvJ/vLnzT/UQPrEuwt/irPkFtedPD
	 6CLkm71ekCQatyEWvMsxvkhytUFHb1LyJ7WVhAA9t0+GhP3g8KqiNAJaqwwRtAZ8yPYOr
	 jn96Eksbqa69vypWCGlpNSXARm2fTDu2lVLN0xI1RalqeFcKYQNQn4MjtG9GeatyWt3yn
	 ib66AE2x3a3BDJCn/KtfZN7XIznCNhLcuOqFWMIunQz1oMokLWWNeWARo9ATVju1TOmM+
	 TKHRy4A4K4zICf00aLl8eoBgQBa6D+MqTWaDE6nGwWdTiIVtA5vJBSSofEtaO1wICFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qMvnTQc91cnMUR8lJRAGnjjI+rnkZUBZfaWGNk2jrXU=;
	b=vqPyY6+yrTFTb5ChWhIgzBbrLGKVM4LTcDyDdDXiq5PB1Ue1zx/iYUVTa06hmDiiQioy
	 2nVFm3435k+hbIVUxMlUg53PRiamjzb8Ems+WqNXAktkUAfRkgAlr4Kx+7y3WP383o1El
	 6QuKp++xKXp5a9Xjw49TKuwpJVSSoJwdDTTfSk26c+bnroNc8xb2Jgafi7zpom9hh4LIH
	 g03dSEM9nQb/iEwAyyreQVDwpy8jgLTZczy9qBUwpSj3s62oIR1BawSO8/47RRQZMDWfm
	 r8cp5jrAp8n332q069PUbOypaacWvjSqUSs0eQrbToA08BtGD60rUpkjLWgj9s1+Rfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSzQwa9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DC9606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 06:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSzQwa9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6881F00936;
	Mon, 14 Dec 2026 06:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231128;
	bh=qMvnTQc91cnMUR8lJRAGnjjI+rnkZUBZfaWGNk2jrXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSzQwa9+S40LIyVWZrTp48tibYhU9qaltM6I1fVY5pjejTZhwOVtFrTDeP1ZMhglK
	 GW7xpfRHV93qoO2B5aTWupYyjS5f9qLBiv42kG/IjbeZwz+QD/CBlTjG9IZgmt1XMo
	 R5+ZgVGTLry6MG21G76lORIN/rVwRTKjPWIS9V8D/4ekY/sFq5o2FW9LIUAZ8/H4zi
	 XpQiadoR9uGLOF+oniCGH8i9OHZrbc2xC61Bar32nmLXoJfHnLOr1KgFL0ixyLO04K
	 8jbKo8Y3hwm3cF/RvXH5vyCpH2Q4aN6TPgDcyrjzNUzR6h+frOvcMW+bOCXdcKWeLu
	 dkDPg5C8wskEg==
Message-ID: <sashiko-outbox-267943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] scsi: scsi_debug: wait for error injection RCU
 callbacks on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214-feat-scsi-host-release-barrier-v1-1-439a35c3899f@linux.dev>
References: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
 <20261214-feat-scsi-host-release-barrier-v1-1-439a35c3899f@linux.dev>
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
Date: Mon, 14 Dec 2026 06:52:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: scsi_debug: use kfree_rcu() instead of sdebug_err_free()
  callback
- [Low] scsi: scsi_debug: missing Fixes trailer for commit a9996d722b11
--

commit ccb23f046bfb96fd0298eae180e71202571d5654
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

> scsi: scsi_debug: wait for error injection RCU callbacks on exit
>
> Removing a device frees its error injection entries with call_rcu(),
> and the callback, sdebug_err_free(), lives in the scsi_debug module.
>
> scsi_debug_exit() has no rcu_barrier() of its own. The callbacks are
> only known to have run because releasing each SCSI host currently
> calls rcu_barrier(), which the SCSI core does for its own callbacks.
>
> Call rcu_barrier() at the end of scsi_debug_exit().
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

[Severity: Low]
This fixes the missing module-exit RCU synchronization for sdebug_err_free()
introduced when device error injection was added.  Should this include:

  Fixes: a9996d722b11 ("scsi: scsi_debug: Add interface to manage error inj=
ection for a single device")

> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index c5c4312e23aac..f46f712d0f3f5 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -9055,6 +9055,9 @@ static void __exit scsi_debug_exit(void)
>  	xa_destroy(per_store_ap);
>  	async_synchronize_full_domain(&sdebug_async_domain);
>  	debugfs_remove(sdebug_debugfs_root);
> +
> +	/* Wait for sdebug_err_free() before the module text goes away */
> +	rcu_barrier();
>  }

[Severity: Low]
Could the three call_rcu(&err->rcu, sdebug_err_free) call sites in
sdebug_err_add(), sdebug_err_remove(), and scsi_debug_sdev_destroy() use
kfree_rcu(err, rcu) instead?

sdebug_err_free() only calls kfree() on the containing struct
sdebug_err_inject.  Replacing it with kfree_rcu(err, rcu) removes the
module-text RCU callback altogether and avoids adding rcu_barrier() to
scsi_debug_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-scsi-=
host-release-barrier-v1-0-439a35c3899f@linux.dev?part=3D1
