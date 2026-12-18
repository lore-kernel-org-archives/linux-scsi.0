Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606201;
	b=jkYaN5jRexMrhELpLQaa8utjZgS02k9fnaz6txvtin8R14ek1jm5Qdff9v4xYxxc4/8G
	 p58p88jrFFMvaSBynWIgdzIAamfhV/gZrbdkcjk4KmrVtA7D2rl8CqOAaynVQRilruNQB
	 3PtmJwduCyccQvhcMvpeQfYlM8jNDeA+HLNxwrDP2XyF14iPFPUXeRBd46RCTIc32X0+/
	 tU1fXDNghCcjslTnMFjW7n+pEWFTa/2GeUG8/ywTkjyVu7Nk6ESKwApd6p7vw6BYhit0S
	 4ah71HeIEyjYVEKeGFopA5d9WGWjgPB851VUl3IJyn6PxlLhtY2w0Kjq0G0cpk/x8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OZpgKRnSWMPUU0AmifGX8kjiap7kYh5UAa2QENPbg1U=;
	b=VgNbtB7fEin7XtPvlTt/guzxwlrBv3oVK4M2Mc8blVsQ+nCzdkD+p/OzHcqU2vmisGBu
	 AOVle6f6UeLkJmAVO3mUogpI6yv3vl2Zn56oAAk9aFpPLjr+JOh3nepTFBIY9IQhrQClY
	 xz4eoyhcrPGCn0zxJfUtogX8p3yBlvBtkNPNlnplJ5PmkJhqs9HfbG12VdJiE3A16y8mb
	 YHV79Vyy+El77wK7D2p7RwlxeIS+aUXID1r4d44e/CLCblwpoypNNRkV2fE3tLB6DMf/C
	 0Jg+V3xtP8DwXmSCG2d0SlsalDum9fmVq2uSD0TZCZUuPA3WyMbU40mEKHYWqltn+3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UC27DbzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820AA606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UC27DbzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0427C1F000DB;
	Fri, 18 Dec 2026 15:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606201;
	bh=OZpgKRnSWMPUU0AmifGX8kjiap7kYh5UAa2QENPbg1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UC27DbzJNkHpAz66OBOQTjw2c867ATE+ZC0RLf4I0aG87PNjSqUo6l3TZPmXI+Uys
	 KVs0Wh9tPVJ7g9RnCR87XV6MdmqzuBVynofLbdSAWd586llhYR55l9Ss93g6ml+NDH
	 heaByTaeMwzOHF5G45FPtY1clwCfvKEQ4dcUUc3Ha5dhf040/XC52kqt14+nijgDpL
	 ScfaZ6Gp8LdIwgRF/HjknWJ417VHR95mpYCuGET+gnAKfGu8Og7BUMNbWpBCfFxQhk
	 mjniuL93CQhf2ncYI5hq9dM8hYeuwodTDoZ5bZj5MQB0LK9jQybGdTF5LrT5U8prXe
	 VkJXJ6qZUYudQ==
Message-ID: <sashiko-outbox-277977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Reply-To: sashiko-reviews@lists.linux.dev
To: l1za0.sec@gmail.com
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261218144754.3482528-1-l1za0.sec@gmail.com>
References: <20261218144754.3482528-1-l1za0.sec@gmail.com>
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
Date: Fri, 18 Dec 2026 15:03:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: smartpqi: premature pqi_free_device() UAF on LUN re-add
  or growth
- [Medium] scsi: smartpqi: pqi_remove_device() skips pending I/O drain
  on higher LUNs
--

commit 5a349a24b679463d2a11745d15f9675b7ab61799
Author: Haocheng Yu <l1za0.sec@gmail.com>

scsi: smartpqi: preserve LUN count across rescans

This commit stops pqi_scsi_update_device() from overwriting
existing_device->lun_count with new_device->lun_count during a rescan,
so the countdown decremented in pqi_sdev_destroy() is preserved.

> diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpq=
i/smartpqi_init.c
> index 9401d93474044..31adeddfd1f68 100644
> --- a/drivers/scsi/smartpqi/smartpqi_init.c
> +++ b/drivers/scsi/smartpqi/smartpqi_init.c
> @@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctrl_=
info *ctrl_info,
>  	existing_device->sas_address =3D new_device->sas_address;
>  	existing_device->queue_depth =3D new_device->queue_depth;
>  	existing_device->device_offline =3D false;
> -	existing_device->lun_count =3D new_device->lun_count;

[Severity: High]
Can removing this update cause a use-after-free on struct pqi_scsi_dev
when a LUN is re-added?

pqi_sdev_init() binds sdev->hostdata to an existing device without
incrementing device->lun_count.  Deleting one LUN of a two-LUN SAS device
via sysfs drops lun_count to 1, and a later host scan (sas_user_scan() ->
scsi_scan_target()) re-attaches it while lun_count stays at 1.

Because rescans no longer restore lun_count, destroying either LUN drops
lun_count to 0 and calls pqi_free_device(device) while the other
scsi_device is still live.  Subsequent I/O or sysfs reads on the
surviving scsi_device dereference the freed sdev->hostdata pointer.

Tracking attached scsi_device instances with a separate count incremented
in pqi_sdev_init() and decremented in pqi_sdev_destroy() would keep the
lifetime count independent of the controller-reported LUN count.

[Severity: Medium]
Does preserving the decremented lun_count cause pqi_remove_device() to
skip draining pending I/O on higher-numbered LUNs?

pqi_remove_device() iterates for (lun =3D 0; lun < device->lun_count;
lun++) to wait on device->scsi_cmds_outstanding[lun].  If LUN 0 of a
two-LUN device is deleted via sysfs, lun_count drops to 1 while LUN 1
remains active, and rescans no longer restore it.

When pqi_update_device_list() later removes the device, LUN 1 is skipped
before pqi_free_device(device) runs.  If LUN 1's scsi_device is in
SDEV_CANCEL so __scsi_remove_target() skips it too, in-flight completions
on LUN 1 hit a use-after-free in pqi_prep_for_scsi_done().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218144754.3482=
528-1-l1za0.sec@gmail.com?part=3D1
