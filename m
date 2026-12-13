Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204051;
	b=fs+VQM6Veb+dtWiU3a7UiivS0gwHBHWbZSTqZ3vfLyA1SiYWWdSlXZPMQDTKIFYZax89
	 WWIOOHsUYBtcTbF4wag4IQv+q2LwVMWpNvpLqYl+ei/xTevSxINoB8kVtbt4y8BuvjbQi
	 v4CxnPOVLNIsXf9La74oZnRHCBkKO9ZB1f8V0DbUPThxaGgxjx37IflGV9yM3Hj1Ztuhk
	 NTE5pNcNi9elw/GP3PSYaKghQQv9JEbykkOTCfBu3uUPX69DRMWEA9flKx7N7Y7lGQUZe
	 A+QDKT4CYFfSe/1k2P4n3bHMTnGO6icVdGCr4LfA0FZ3UvXSxrgMLMGKFzQECxSREzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s/Ffr4igVkYBdKFXovp0ITS9WlzkM1Z9eJcH9hW4c/A=;
	b=vQIoCOStWqDzt3ShvqrG2YE4KoW+cltqiqyYmFg/b9+MOCx5IE0qgiNKSAL8GSd950dx
	 +UdkDh5dNFbXsJRpJXmf/LjOgOZXrcEM7b48CtP+dB1O5nWVt6P9X/BZTzjFYFuNgTBYe
	 Km6kNEwjVnBwLIQKV5sSN0M1TnYGjnEi8wercvSN7sv5Pt0Fe4oqCVekZjrTicXUCOYlb
	 6iUh5FKyICuRGgLXURSm4hnevOSND+548tWx+2183mPHsmDbkHwRGoJC+HPPMErYRheu3
	 h7cmbprHCN/qJxVL4DnULnz6Y73X5fDFMa3rMeQbUC+NOCE6oTXUa51YYzdk7yuYiXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntrdnXNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20522606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntrdnXNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89271F00936;
	Sun, 13 Dec 2026 23:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204050;
	bh=s/Ffr4igVkYBdKFXovp0ITS9WlzkM1Z9eJcH9hW4c/A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ntrdnXNd3jSmagdF463Y8Kootd4n+APL680jC4tH4dsueOYFlNq4Z+nj+a5+CQS9A
	 eCdzH9b/X6SDK/NeQvcsdqYrC/PBv9uiPhl7+QvGEX6NdA5SGb/UzCZENdO6v6AUT/
	 TVQEVL16yYjCZD/fjqQGcz/gvvuaLAzvyYBlkyfeJJZbc/uy4niGYJ6852NbTaHdGJ
	 FykruQh8XZNMOC9f3GdAVP0tgd1Crbihjdl6m02N88zyC2puB4CaUGDWNdRGgn6XY4
	 1Bc6s+bM2jLfJWuylkyRuSSyzPs7dANpiugr+Uf5ZpVzgJEsAso4eHnQtfIA9iYPEe
	 lsmcZ0SbpMMvg==
Message-ID: <sashiko-outbox-267435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/16] lpfc: Increase the max_luns default value to
 65535
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-15-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-15-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:20:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: lpfc: inaccurate SCSI midlayer claims in lpfc_max_luns
  comment
--

commit 957da59c1691115baf31e0624d229870877cb380
Author: Nigel Kirkland <nkirkland2304@gmail.com>

lpfc: Increase the max_luns default value to 65535

This commit raises the default value of the lpfc_max_luns module parameter
from 255 to 65535 and updates the comment above its definition.

> diff --git a/drivers/scsi/lpfc/lpfc_attr.c b/drivers/scsi/lpfc/lpfc_attr.c
> index bb5c84f0b7877..cf5476188940e 100644
> --- a/drivers/scsi/lpfc/lpfc_attr.c
> +++ b/drivers/scsi/lpfc/lpfc_attr.c
> @@ -5430,28 +5430,34 @@ LPFC_VPORT_ATTR(discovery_threads, 32, 1, 64, "Ma=
ximum number of ELS commands "
>  		 "during discovery");
> =20
>  /*
[ ... ]
> +# lpfc_max_luns: maximum allowed LUN ID. The SCSI midlayer requires the
> +#    LLD to set this value in its scsi_host template. This is the highest
> +#    LUN ID that the midlayer allows on the LLD's shost when parsing a
> +#    REPORT_LUNS response. It is also the highest LUN ID the SCSI midlay=
er
> +#    scans when sequential scanning is used.  In modern linux distributi=
ons,
[ ... ]
> +# NOTE: There is a chance the SCSI layer might execute sequential scan f=
or a
> +# target that does not support REPORT_LUNS.  For those customers, the wo=
rk-around
> +# is to set this value to 255 and rebuild the initrd.

[Severity: Low]
Are the two SCSI midlayer claims in the updated lpfc_max_luns comment
accurate?

First, struct scsi_host_template has no max_lun field; max_lun is a field
on struct Scsi_Host initialized to 8 by scsi_host_alloc() and set per host
instance in lpfc_create_port().

Second, scsi_sequential_lun_scan() caps max_dev_lun at 8 (below SCSI_3
without BLIST_LARGELUN) or 256 otherwise and loops while lun < max_dev_lun.
Sequential scanning therefore never probes LUN 256 or higher even when
shost->max_lun is 65535, so setting lpfc_max_luns to 255 only skips LUN 255
and does not avoid sequential scanning or 8-bit LUN wrap-around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D14
