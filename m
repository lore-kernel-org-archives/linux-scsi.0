Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628131;
	b=jIzUaHHWmfo0EC2dvHij87kiuqx6gFhWj0n1kD1D1L+Qn8fGjSJxxCVAJ1wHVZuTbDPG
	 ICw5GSjodMjD3/2VtxfaJdaQ6q7BF0mWy+/1aYNtDgG/16VojmD7a6x/MGm2HRSCW5JiF
	 ikS+8P6kmEmadIJ1dtWbUmkPWf+WgsfWASBpYX6DkFxH5wqVWqn2+/T0CR2zqyWzhXSBs
	 CzK5fQjHHlcEBZ1gZ+NoohWCubKyQGQ4TrIKvtXZfvifipvzWv+q7HhIczbn/Gn/Y8xaL
	 WqbeqKhxddJ7VcafTnokjOR+nc2mjs1d7g29MOPWAZe50IWvDjbTV1Z0hI8mf1nhoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8YUO+i3s9oePIYhafdRfflLUydgLOkua1DuL0M/9twU=;
	b=BZhcV84jchVz5MOJvFJlHUxEXFoRjpjepRVoOxyUNtmNNXMMMCP65ayPVvGKMDEwZ47l
	 4vHdcBFhSxk5odyUmfXRcRRCNanScKvmGmfkm29yhO7IPUhnh7la93akiW46WS5B6ttQL
	 Bo3A9+GHHcyK3cuky489lWRieLp0piJUiycv2o4fyRX3hZjW8X26Yvo5TOmKC8fTRXFdU
	 LdghQwA8JsabuZy7DF5nqeDUMcewtxTLm/hN1TF2L62RGLa7RCs8SXnqczKUiWJdror7s
	 FQU24Vk5VgA1cjokMKv1YZXMmo7wG/6Eez/sHbYnq/9cVsw88ypWFJzLrtgPV8z6mng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn0vaSw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06506606A31F;
	Wed, 30 Dec 2026 10:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn0vaSw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567C81F000D9;
	Wed, 30 Dec 2026 10:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628130;
	bh=8YUO+i3s9oePIYhafdRfflLUydgLOkua1DuL0M/9twU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nn0vaSw+qBCRRfRlKG3AC2KVgn2YTUhZHPPeY7miwj7KtNuAj9j7ocJH0IQTfrhZr
	 6lCFzEFC8ALxHYSeQtFWdx6QasYFIBNXg/fpGoYiHO2vSH1774qsjLsWTVPQ0kaQNG
	 uH1IK6icTfzFa3+/TS2UsGciheUhRkevCEGIoMg5yI0np5moQJm7BIcoSbyPuZuM05
	 +TCs/WEBfI/KmpVherrGexZwjI6kcY5C4D13cJ4w1PVD5YyGVKpOVJ+PeEuOj3z8mU
	 QNB82AKfAbxbKSMS+vAPAhQiBaxUnyU0GCcBzZgoe0dOW5LB39MaowBHbgWmqEKpJa
	 n2wueQmcIFIDQ==
Message-ID: <sashiko-outbox-292725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-blazer-ufs-v2-8-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-8-e7a333deffb9@linaro.org>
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
Date: Wed, 30 Dec 2026 10:55:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ufs: ufs_mtk_pwr_change_notify() not updated for
  ahit_skip_restore
--

commit ade6b071d7470a7f0b62b5f071d2fd49eb1f3f30
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT

This commit adds UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT to disable Auto-Hibern8
and wake the link before stopping an MCQ submission queue.  It expands
hba->ahit_mutex and hba->ahit_disable_depth into a shared core and host
protocol and adds hba->ahit_skip_restore to prevent re-arming Auto-Hibern8
early.

> diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
> index e10f671811cd8..2dd315bb00f6c 100644
> --- a/include/ufs/ufshcd.h
> +++ b/include/ufs/ufshcd.h

[ ... ]

> @@ -1158,14 +1173,23 @@ struct ufs_hba {
> =20
>  	/* Auto-Hibernate Idle Timer register value */
>  	u32 ahit;
> -	/* Serializes AHIT register access between sysfs and the host driver */
> +	/* Serializes AHIT access across core, sysfs, and host drivers */
>  	struct mutex ahit_mutex;
>  	/*
> -	 * Nesting count of host-driver paths that have AHIT forced off.
> -	 * Non-zero blocks sysfs AHIT writes; AHIT is reprogrammed only when
> -	 * the last disabler drops it back to zero. Guarded by ahit_mutex.
> +	 * Nesting count of paths that have AHIT forced off. Non-zero blocks
> +	 * AHIT writes from sysfs and ufshcd_configure_auto_hibern8(). AHIT is
> +	 * reprogrammed only when the last disabler drops it back to zero.
> +	 * Guarded by ahit_mutex.
>  	 */
>  	int ahit_disable_depth;
> +	/*
> +	 * Set when the first disabler observed AHIT disabled in hardware or
> +	 * when ufshcd_hba_stop() disables the controller, so releasing the
> +	 * last disable does not arm AHIT early. Cleared by
> +	 * __ufshcd_configure_auto_hibern8() or when the last disabler exits.
> +	 * Guarded by ahit_mutex.
> +	 */
> +	bool ahit_skip_restore;
> =20
>  	unsigned long outstanding_tasks;
>  	spinlock_t outstanding_lock;

[Severity: Low]
Should ufs_mtk_pwr_change_notify() in drivers/ufs/host/ufs-mediatek.c also
be updated to follow this shared ahit_skip_restore protocol?

It is the only existing host-driver user of hba->ahit_mutex and
hba->ahit_disable_depth:

drivers/ufs/host/ufs-mediatek.c:ufs_mtk_pwr_change_notify() {
    ...
	case PRE_CHANGE:
		if (ufshcd_is_auto_hibern8_supported(hba)) {
			/* Block sysfs AHIT writes while we force AHIT off */
			mutex_lock(&hba->ahit_mutex);
			hba->ahit_disable_depth++;
			mutex_unlock(&hba->ahit_mutex);
			ufs_mtk_auto_hibern8_disable(hba);
		}
    ...
	case POST_CHANGE:
		if (ufshcd_is_auto_hibern8_supported(hba)) {
			mutex_lock(&hba->ahit_mutex);
			/* re-enable only when the last disabler drops off */
			if (!--hba->ahit_disable_depth)
				ufshcd_writel(hba, hba->ahit,
					      REG_AUTO_HIBERNATE_IDLE_TIMER);
			mutex_unlock(&hba->ahit_mutex);
		}
    ...
}

During probe or host reset on MediaTek hosts, ufshcd_hba_stop() sets
hba->ahit_skip_restore =3D true, and POST_CHANGE then drops
hba->ahit_disable_depth to zero without checking or clearing
ahit_skip_restore or checking ufshcd_is_link_active(), arming Auto-Hibern8
early and leaving ahit_skip_restore stale until
ufshcd_configure_auto_hibern8() runs.

In PRE_CHANGE, hba->ahit_mutex is also dropped before
ufs_mtk_auto_hibern8_disable() clears the register, so a nested disabler
seeing non-zero ahit_disable_depth would assume Auto-Hibern8 is already
disabled.  In POST_CHANGE, hba->ahit is read without READ_ONCE() against
WRITE_ONCE() in ufshcd_auto_hibern8_update().

Factoring the ahit_mutex/ahit_disable_depth/ahit_skip_restore disable and
enable logic into shared core helpers for both core and host drivers would
keep the state machine consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-blazer-ufs=
-v2-0-e7a333deffb9@linaro.org?part=3D8
