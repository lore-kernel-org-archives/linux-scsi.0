Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463637;
	b=jxAJhcpYjQ1eD5uZK75bB4beU0jGXZcUzEPa0npBMncry+bqBHByRCfJpidqEu3Wi12m
	 nVE1xuVSCSmrieO6LvrOgYfnaZHwgUJK0oj1Lcd3Vb3FamBki4udC1dZ9y6u9qvBgn03K
	 gJDwlb2FRZj6zsR8F8zbKKmNgm8BSSJBkz3m0ZTI/fRxG9tEvlESKBlgK3C2r7qGziTOH
	 jmk/fXeU4YKuP3sg5HxAmB7O1FxQkTc27KF1iIlWMNdD6UNTC3MP8r3Pgw8o7KZXp9H2j
	 CViQ3K3rMCRbjEBH6LLQsnGMyyNbWB714Fxi9QrXC/j0sj6wkurQZMmjPUbO9Itx3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B/gIkP0ySU2aUivWnsEEvSzBxkwdXkAi/C+UbfRWJHE=;
	b=NpCP/hK0hPnfuK6ft+YmyHYI/vdztlJJJLzCfuPW/n7+xcOm564E3+eoU9Org/+uiDpM
	 h+ILovgNQ+kAljaqKZFX161PdVoz1jR8SG2BygQn0SsZq342UgojLLNeBekFA0DFQYMwj
	 QhLirYiYseO6syegkXTXTRi+dW0iTspP4d9cq2m5pvlx3J+Y5e5bRGbZ3+Zng90OFaI8w
	 gnUBeB2/1gGiF4i7Fse8GjAzFVJEZzkvPLnkZVo6xEkh1kaFjOksBoWrBkH/EsYFT1Zix
	 vib+6Sw+LYNvFWLmuOnNVOuTdsKDbNrJamV79TugrKqQiM1joT5nRuOQLyQANFl9lYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfuuLU7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FAB606A31F;
	Mon, 28 Dec 2026 13:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfuuLU7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6361F000D9;
	Mon, 28 Dec 2026 13:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463636;
	bh=B/gIkP0ySU2aUivWnsEEvSzBxkwdXkAi/C+UbfRWJHE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZfuuLU7LhLa3LArJWAvNK5ovQqWESwq208WUShmHMcfX1eRbx+rCzrPYsVwYH+4F4
	 gy4i3itqqnzWXK/IDtBMNdXdOAWEndGy51SylgcWVI9DoOrMYao8W57jb7XGYDf1xR
	 PypouBRxJZPF4sLwG4VwkRwUPhf5CZpmy3awgGbdYB39b/lxWGYy6ITZOERtGqeRAs
	 ypztzvHmNqP0YSe5IRQMmNg4ICMSOJvytIstJBocuO5mRtqw5SWeuIdsOzduqWhVVX
	 R4tbm676JxbrcM/v7L7VYHU4azYPY7WK3Ec1DEJfqMlgkChpdOmsKlfm795A1OWBVd
	 2PDGE6IOAv1DQ==
Message-ID: <sashiko-outbox-290433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: core: release the RTPI when enabling a
 TPG fails
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261228210508155wR8pSrRUGnlgnJDFVmerO@zte.com.cn>
References: <20261228210508155wR8pSrRUGnlgnJDFVmerO@zte.com.cn>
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
Date: Mon, 28 Dec 2026 13:13:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: target: target_tpg_enable() leaves stale auto-allocated
  tpg_rtpi
- [Medium] scsi: target: racy xa_erase() in target_tpg_enable() can
  erase another TPG
--

commit 158f7bc7d59746cdacb2f2c6ccfdfa881f8e7996
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

scsi: target: core: release the RTPI when enabling a TPG fails

This commit changes target_tpg_enable() to call xa_erase() directly when
fabric_enable_tpg() fails, instead of calling target_tpg_deregister_rtpi()
which skips the erase while se_tpg->enabled is still false.

> diff --git a/drivers/target/target_core_tpg.c b/drivers/target/target_cor=
e_tpg.c
> index e615e5e304273..99b19a9a63d33 100644
> --- a/drivers/target/target_core_tpg.c
> +++ b/drivers/target/target_core_tpg.c
> @@ -488,7 +488,11 @@ int target_tpg_enable(struct se_portal_group *se_tpg)
> =20
>  	ret =3D se_tpg->se_tpg_tfo->fabric_enable_tpg(se_tpg, true);
>  	if (ret) {
> -		target_tpg_deregister_rtpi(se_tpg);
> +		/*
> +		 * se_tpg->enabled is still false here, so the guard in
> +		 * target_tpg_deregister_rtpi() would skip the erase.
> +		 */
> +		xa_erase(&tpg_xa, se_tpg->tpg_rtpi);
>  		return ret;
>  	}

[Severity: Medium]
Should this error path also clear se_tpg->tpg_rtpi when !se_tpg->rtpi_manua=
l?

For an auto-allocated RTPI, target_tpg_register_rtpi() stores the newly
allocated value in se_tpg->tpg_rtpi.  Erasing the slot from tpg_xa without
resetting se_tpg->tpg_rtpi allows another TPG to allocate the same RTPI
while this disabled TPG still holds it.

If both TPGs share a se_device, target_emulate_set_target_port_groups() and
core_scsi3_emulate_pro_register_and_move() match lun->lun_tpg->tpg_rtpi
without checking se_tpg->enabled and stop at the first match, so the
disabled TPG can intercept ALUA or PR operations meant for the active TPG.

[Severity: Medium]
Can this xa_erase() remove an unrelated TPG's entry from tpg_xa?

Configfs attribute stores on the same TPG can run concurrently without a
per-TPG lock.  Because se_tpg->enabled is still false while
fabric_enable_tpg() runs, a concurrent write to the rtpi attribute can
overwrite se_tpg->tpg_rtpi with a value owned by another enabled TPG:

CPU0                                   CPU1
target_tpg_enable(se_tpg)
  target_tpg_register_rtpi(se_tpg)
    se_tpg->tpg_rtpi =3D 1
  fabric_enable_tpg(se_tpg, true)
                                       target_fabric_tpg_base_rtpi_store()
                                         if (se_tpg->enabled) // false
                                         se_tpg->tpg_rtpi =3D 5
  /* returns error */
  xa_erase(&tpg_xa, se_tpg->tpg_rtpi)  <-- erases RTPI 5, leaks RTPI 1

When fabric_enable_tpg() fails, xa_erase() deletes the other TPG's live
entry from tpg_xa while leaving the originally registered slot leaked.
Serializing enable/disable and rtpi_store with a per-TPG lock, or saving
the registered RTPI locally and erasing it with xa_cmpxchg() to verify
ownership, would prevent cross-TPG erasure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228210508155wR=
8pSrRUGnlgnJDFVmerO@zte.com.cn?part=3D1
