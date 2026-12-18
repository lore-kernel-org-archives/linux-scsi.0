Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552110;
	b=lRNXlxEp3lzfIbRzMfWx8kZnDuyLGhX05Fy0DYZB9WbZqcfuCenQMDD+ZjY/bfXsfQzl
	 YSXRTa8Faz/8hwOJBqNHVfGQMSyF5QEyAeH7Yx2qxlay+MP4/dy5h3ZMwaUvjmXzRxq5o
	 L9Shs4a9JcUfh28t2Hdj3slNkcGFKsJ1QEwqIJDZ6Hf/VqQVyO46i30mmKMxnGgMlrcsx
	 mtDyTdh9d96njQm8RrUxM6qK/1T06GBiU9aaJEWjHzSJ2dnHX3g4Nv9MowTUIsvztMral
	 YEndb9Kgb6XtBvaeYlM5Kkr70Vb8Dhth9kKr4TsjImlzp+IYLFjuZKcGll6AQU4NW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CmP1ieq8TrykK6JSPXoNrCqpDjXhzZ5fuwq2A72x/sk=;
	b=4hWpv36jb2MZ3MxOKSNJiE7a16riXcWGjryZ4mNdWIgahvW2XSMDw5OmzjfuUjB9eSf1
	 LBbsR8s6bzRV2qr50BbKgDLykWQlptAQkGFk3UJT96wVQXN2f7kyOvhGcbpID/7rSaJb5
	 wgYXJvkYd1PNl2AZefZxYZbVgfqOMYCbdRAAvzhLW7iaHyolVSiaOjZ8DWMluAMgOU6WJ
	 WXPA2qfQxLVhJJoI9Zzg94th9f1yHKsVjrhxufQTYZFirJ/cGU4TX0A3JUNGD8LFf9Izv
	 vVaiLAHor9WrAV2Mobbwa8XthH0zCQxsYcSwUCQBkSk7b/YItkdWPLAoENcmnNocnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKezfgUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EEC606A323;
	Fri, 18 Dec 2026 00:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKezfgUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A0D1F000DA;
	Fri, 18 Dec 2026 00:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552109;
	bh=CmP1ieq8TrykK6JSPXoNrCqpDjXhzZ5fuwq2A72x/sk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKezfgUlpDPSK0whtGi8ejcZVDDJ0uLrb0+cviPbSRyVnvj1zMgtyaFGWvby4xoad
	 u7frYSCr8W4bx9x8E2hZiJPFbmPH1WJowhmYkGN481smTOgz3UsMbLG3gBlEU5RWQl
	 eofMZzita3d9zSOIrg0kMIesWTsOhRRlnowNMlW5SSgjJ52UdLNyE44wni3C8B+A1F
	 GHeaYxFzVzSwRdRVKEeofOVDzKx9HITozMSVOkJHHj9njOEVj7RIVmvGHSolWDkk2Q
	 NXLtzQPxmUymiAZXAOdFeD9qD5X+DBl38TYyVyNbq5WVRLM7Tic+mI99rV2zKndTTk
	 noTBFRDJ8s4sA==
Message-ID: <sashiko-outbox-276448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] block: mtip32xx: add blkpg.h header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-scsi@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217235100.1583480-2-rdunlap@infradead.org>
References: <20261217235100.1583480-1-rdunlap@infradead.org>
 <20261217235100.1583480-2-rdunlap@infradead.org>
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
Date: Fri, 18 Dec 2026 00:01:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] block: mtip32xx: unnecessary blkpg.h include for unreachable
  BLKFLSBUF cases
--

commit 7726ed31670fc3ae526dabe29853a6937db7d7d2
Author: Randy Dunlap <rdunlap@infradead.org>

block: mtip32xx: add blkpg.h header

This commit adds #include <linux/blkpg.h> to
drivers/block/mtip32xx/mtip32xx.c in preparation for moving block ioctl
definitions out of fs.h.

> diff --git a/drivers/block/mtip32xx/mtip32xx.c b/drivers/block/mtip32xx/m=
tip32xx.c
> index 2b8a60e35d569..c78e6ffecf3d5 100644
> --- a/drivers/block/mtip32xx/mtip32xx.c
> +++ b/drivers/block/mtip32xx/mtip32xx.c
> @@ -21,6 +21,7 @@
>  #include <linux/module.h>
>  #include <linux/blkdev.h>
>  #include <linux/blk-mq.h>
> +#include <linux/blkpg.h>

[Severity: Low]
Is this include needed, or can the unreachable BLKFLSBUF cases in
mtip_block_ioctl() and mtip_block_compat_ioctl() be removed instead?

Those two cases are the only references in mtip32xx to ioctls moving out of
fs.h.  blkdev_ioctl() and compat_blkdev_ioctl() both call
blkdev_common_ioctl() first, which handles BLKFLSBUF via blkdev_flushbuf()
and never returns -ENOIOCTLCMD, so neither callback can see BLKFLSBUF.

Removing the dead BLKFLSBUF cases avoids adding the linux/blkpg.h dependency
and simplifies mtip_block_ioctl() to call mtip_hw_ioctl() directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235100.1583=
480-1-rdunlap@infradead.org?part=3D1
