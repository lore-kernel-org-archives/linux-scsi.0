Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013565;
	b=jo3+6/rJI/CBkmQDgGa0f3xsvYWTT/XR+92ztJfLcDdDSGWPQxNy6omLTWVttxfYUgy+
	 jc6Abl4J2qMB2OGY/ZFCZw7KYw/pMcFQBz3L9W0YRJyfgQE0LHrX6kjKOMrlk6hMOph6n
	 ksEoA+wcFk8KDgbJ4EPn5u8jmPOCUmLb1PI1CCFxJPJffY4RJMn4zjFoqQ7e1KG86ZQEu
	 txE0zAgtB2+Nf8n/l1Zw2ST5l/gmgwJajevjSjKkKVHc6nN1YIzZ5CxOfpglyXZmfntCX
	 zuFFxR2fyGrYLNOLw7L8Sb0T5zZStbqEvoPZN+U7IwC2/gFAS3wemb4gzXZJ6XyRIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QxydVcMwSgvAhl4ebWB5D4JlUdwWFE9D5yJFDDq4JQM=;
	b=XtFWVgFsxf7+3icqMKFC5i+X9vU42gui5a5G1wd/alXG02HAaFlJZLhxY+VPZQ4msDrG
	 56XvSmwmx4bKPseeWj8QsBXBHOMhqlmOYuFDlW5oiqsF0lIBt131KvSXnbL/OQ+HQcPHY
	 EKrcltR9NM7zmV8Sm6766Z70M076XvV90KLgetyyxWdI3wGKby0d12Ut9a+fTXzeATTZX
	 Auk7ddenZqB46de766z21dALLS3lX7OIY14CfYb91U1JZ53Fu5k3t/eA692hEEizWGJlT
	 uPktOQ72G2MRFMdIDchAGGXJeJXaEpGF5uocD7Y8135d8CktD24g2Y8PPLrHetEmE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckbl5m7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54161606A336
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckbl5m7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1BC71F000D9;
	Wed, 23 Dec 2026 08:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013564;
	bh=QxydVcMwSgvAhl4ebWB5D4JlUdwWFE9D5yJFDDq4JQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ckbl5m7fkNdg4rYwoh/IE8rslks9GYS92a1XKr/xZ8T+YoDjJ/L3Q5H8noU0O6D96
	 ydjVu/g6xFTMI2zKx3Bb/vKgRFkpUNXfb+baz5iN68gIjR4ZJ+EIGEHbBh9r/2OwET
	 fBOIZ+CIZhATW/pgiFS85jKAoYJt1UdkTKUkb+YAI0zv1CHx99Tw8fPvy1Jf5CMOX2
	 y/2ZESfrYfH7HpyM95skvFnn8eE5R9KxvcFvcAgHIuE2D8yC62puFM+plUc2Aph1zu
	 JMk4u0lxE16Ql4aN/oDUlTaWoGES9FCQ+MVTVNdoFWn2ysQwWlOQAbGIWtp6BQWpsc
	 W4lXLQSPht7nQ==
Message-ID: <sashiko-outbox-285775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ips: Free the flash buffer in ips_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801271593.3143763.9819992114217726352@gmail.com>
References: <179801271593.3143763.9819992114217726352@gmail.com>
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
Date: Wed, 23 Dec 2026 08:12:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ips: ips_free_flash_copperhead() clears lock bit on
  NULL =3D=3D NULL
--

commit 98a7c6f0f62886b8715ea8e1e4f345172632715a
Author: Alex Guo <alexguo1023@gmail.com>

scsi: ips: Free the flash buffer in ips_free()

This commit calls ips_free_flash_copperhead() from ips_free() to release
the Copperhead flash buffer on adapter teardown and failed init paths.

> diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
> index 85c4fb164743b..0e2f64b21016d 100644
> --- a/drivers/scsi/ips.c
> +++ b/drivers/scsi/ips.c
> @@ -4237,6 +4237,7 @@ ips_free(ips_ha_t * ha)
>  			ha->ioctl_len =3D 0;
>  		}
>  		ips_deallocatescbs(ha, ha->max_cmds);
> +		ips_free_flash_copperhead(ha);

[Severity: Medium]
Can this clear ips_FlashDataInUse while another adapter holds
ips_FlashData?

ips_free_flash_copperhead() does not check that ha->flash_data is
non-NULL before comparing it against ips_FlashData:

drivers/scsi/ips.c:ips_free_flash_copperhead() {
	if (ha->flash_data =3D=3D ips_FlashData)
		test_and_clear_bit(0, &ips_FlashDataInUse);
	...
}

When both pointers are NULL, the comparison succeeds and clears bit 0
of ips_FlashDataInUse on every idle teardown or failed probe.

With ips=3Dcdboot:1 in module builds, ips_module_init() registers the PCI
driver before ips_detect() calls ips_setup(), so initial adapters probe
with ips_cd_boot =3D=3D 0 and leave ips_FlashData NULL.  A later hotplug
probe allocates ips_FlashData in ips_init_phase1(), allowing this race:

CPU0                            CPU1
ips_free(ha0)
  ips_free_flash_copperhead()
    ha0->flash_data =3D=3D
      ips_FlashData (NULL=3D=3DNULL)
                                ips_insert_device()
                                  ips_init_phase1()
                                    ips_FlashData =3D dma_alloc_coherent(..=
.)
                                ips_flash_copperhead()
                                  test_and_set_bit(0, &ips_FlashDataInUse)
    test_and_clear_bit(0,
      &ips_FlashDataInUse)  <-- clears active lock bit

Once CPU0 clears the lock bit, another flash request can acquire
ips_FlashData and corrupt the firmware image being flashed on CPU1.

Returning early when !ha->flash_data in ips_free_flash_copperhead()
would avoid matching NULL against NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801271593.314376=
3.9819992114217726352@gmail.com?part=3D1
