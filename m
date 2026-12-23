Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029207;
	b=cn02Baa+hVrwyr2PJv9eiHERKg3IP4R/PtQfQBkTSSkjQEHyPM/OgWh8onRK1tWaibHK
	 zr9I+w3hax6sT6qumXx3DkFmAOPzazkNlkrAMfGzZ+oSRT0wlmGIqgwAOk3Wbv9t4nPBq
	 JaTFw2d8DqJZDQBty7e0YM8sybt2HRBGu8BTJ2T0oEt8D3d+SihcsNOHgm0L2raFCqKpH
	 StBMv4FQ4wk739STNBAiry5KcsRHd+P4SpX+twUdLjMyP1DBvnlKkT/8/QBzd27V3Idcc
	 cOvQ5qAYQjDVDAS+UsvO9PlM1d4ssol507VxNekaiPugQMU0579PfJ4kk0MsfgWEqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R5WZ6kCt1+Hp43JlLiD/jnwjDvIJXFTOz8LMR4y8XWg=;
	b=qflqMDxxTuuVPckul36TSo7GQAp89howwx1LJuXfiRUvJj9RD0jGVKWhWzn/JIBCo5y8
	 xvt3/riGxhKlA+CQRPxoof2jYU0ekA3QzAf0K2mVdYrI7S4Itm+4ZlqpjyQEIav1cKKcZ
	 g3JqEWoTMwOIsBFNjteTNZHbsb2sSGalf3h6Jop9rPTjqlK2BFEJmM8lUAE6rNfh81Zs4
	 7pNPG7CAgsaDTYZugevTE2lx86k4R1hj8zjypEO7XhAr+bHCnXS25qu+GHzCDpl6/ju1h
	 dNjHnIVh5MWZgvsZz9j6tkaZETCunWVrg2emS4wxOv1byWe77cTtzTPYexmcoVJ6mZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf2oNmJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B463606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf2oNmJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95441F000D9;
	Wed, 23 Dec 2026 12:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029206;
	bh=R5WZ6kCt1+Hp43JlLiD/jnwjDvIJXFTOz8LMR4y8XWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pf2oNmJgp8PTE6+9zv9kaFhK6EAywc9jWJuyskQTkJZnxR+bHRkAYx6Na6vL4PV1U
	 qQ6GEe1SfK01BBoFKbQCEWRwjWLgRYfMseBMv+Lol7NpIsEtX3BgncUvTYmP9aRJD0
	 8Ba4VwmDOFUxkRU2gAdfUnVbtZ/dmU3ebaDHzgI4fk+NjNEc17N3ImI9i2XZZRIb1w
	 QpCLxi6YGJXqcijb+Can8dXlHUpaeOfv/e/KsBUBWlo99o6Yl95T0SuyqxyFjkl6wC
	 E5oOxv0YEY/fOBoDVGvgji8xpLVwGLZsybsksvAWn7pPJ3PIPGozCfNY7asixSoRa0
	 AFNNaZpKQEHJw==
Message-ID: <sashiko-outbox-286101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: ips: Free the flash buffer in ips_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179802839656.3380996.9499700944248531156@gmail.com>
References: <179802839656.3380996.9499700944248531156@gmail.com>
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
Date: Wed, 23 Dec 2026 12:33:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ips: race on ips_free_flash_copperhead() in
  ips_release()
--

commit 558095aa667ded1f24377a68b1038868c9dafaa8
Author: Alex Guo <alexguo1023@gmail.com>

scsi: ips: Free the flash buffer in ips_free()

This commit calls ips_free_flash_copperhead() from ips_free() to avoid
leaking the firmware flash buffer during adapter teardown, and adds an
early return when ha->flash_data is NULL.

> diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
> index 85c4fb164743b..1cf3b06218273 100644
> --- a/drivers/scsi/ips.c
> +++ b/drivers/scsi/ips.c
> @@ -1862,9 +1862,12 @@ ips_flash_firmware(ips_ha_t * ha, ips_passthru_t *=
 pt, ips_scb_t * scb)
>  static void
>  ips_free_flash_copperhead(ips_ha_t * ha)
>  {
> +	if (!ha->flash_data)
> +		return;
> +
>  	if (ha->flash_data =3D=3D ips_FlashData)
>  		test_and_clear_bit(0, &ips_FlashDataInUse);
> -	else if (ha->flash_data)
> +	else
>  		dma_free_coherent(&ha->pcidev->dev, ha->flash_len,
>  				  ha->flash_data, ha->flash_busaddr);
>  	ha->flash_data =3D NULL;
> @@ -4237,6 +4240,7 @@ ips_free(ips_ha_t * ha)
>  			ha->ioctl_len =3D 0;
>  		}
>  		ips_deallocatescbs(ha, ha->max_cmds);
> +		ips_free_flash_copperhead(ha);
> =20
>  		/* free memory mapped (if applicable) */
>  		if (ha->mem_ptr) {

[Severity: Medium]
Can this call to ips_free_flash_copperhead() race with the interrupt
handler and double free ha->flash_data?

In ips_release(), ips_sh[i] is cleared and ips_free(ha) runs before
free_irq().  Once ips_sh[i] is NULL, do_ipsintr() takes its if (!host)
branch and invokes (*ha->func.intr)(ha) without host->host_lock.

CPU0                             CPU1 (<hardirq>)
ips_release()
  ips_sh[i] =3D NULL
  ips_free(ha)
    ips_free_flash_copperhead()
      if (!ha->flash_data)
                                 do_ipsintr()
                                   if (!host)
                                     (*ha->func.intr)(ha)
                                       ...
                                         ips_cleanup_passthru()
                                           ips_free_flash_copperhead()
                                             if (!ha->flash_data)
                                             dma_free_coherent(...)
      dma_free_coherent(...)  <-- double free
      ha->flash_data =3D NULL

If an IPS_CMD_DOWNLOAD command is still pending on the controller and
completes before free_irq() runs, both contexts see ha->flash_data as
non-NULL and call dma_free_coherent() on the same buffer.  When
ha->flash_data points to the global ips_FlashData, a second
test_and_clear_bit() can instead clear another adapter's ownership of
ips_FlashDataInUse.

Calling free_irq() before ips_free() in ips_release() would ensure no
interrupt handler runs concurrently with teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179802839656.338099=
6.9499700944248531156@gmail.com?part=3D1
